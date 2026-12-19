<#
.SYNOPSIS
    Antigravity Agents Playbook Installer for Windows (PowerShell 5.1+ / 7+).

.DESCRIPTION
    Copies selected .agents rules and workflows into a target project directory
    with safe overwrite protection and colored terminal output.

.EXAMPLE
    .\scripts\install.ps1 -All -Target C:\path\to\my-project
.EXAMPLE
    .\scripts\install.ps1 -Rule 02-security-and-secrets-guard -Workflow pr-security-review
.EXAMPLE
    .\scripts\install.ps1 -All -Force
.EXAMPLE
    .\scripts\install.ps1 -List
#>
[CmdletBinding()]
param(
    [string[]]$Rule = @(),
    [string[]]$Workflow = @(),
    [switch]$All,
    [switch]$AllRules,
    [switch]$AllWorkflows,
    [string]$Target = ".",
    [switch]$Force,
    [switch]$DryRun,
    [switch]$List,
    [switch]$Help
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$RepoUrl = if ($env:PLAYBOOK_REPO_URL) { $env:PLAYBOOK_REPO_URL } else { "https://github.com/OpenNovaryn/antigravity-agents-playbook.git" }
$RepoBranch = if ($env:PLAYBOOK_REPO_BRANCH) { $env:PLAYBOOK_REPO_BRANCH } else { "main" }

function Write-Info    { param([string]$Msg) Write-Host "[info] " -ForegroundColor Cyan -NoNewline; Write-Host $Msg }
function Write-Success { param([string]$Msg) Write-Host "[ok]   " -ForegroundColor Green -NoNewline; Write-Host $Msg }
function Write-Skip    { param([string]$Msg) Write-Host "[skip] " -ForegroundColor Yellow -NoNewline; Write-Host $Msg }
function Write-Err     { param([string]$Msg) Write-Host "[err]  " -ForegroundColor Red -NoNewline; Write-Host $Msg }

function Show-Usage {
    Write-Host "Antigravity Agents Playbook Installer (Windows PowerShell)" -ForegroundColor White
    Write-Host ""
    Write-Host "Usage:"
    Write-Host "  .\scripts\install.ps1 [OPTIONS]"
    Write-Host ""
    Write-Host "Options:"
    Write-Host "  -Rule <name[,name]>       Install specific rule(s) (.md optional)"
    Write-Host "  -Workflow <name[,name]>   Install specific workflow(s) (.md optional)"
    Write-Host "  -All                      Install all rules and workflows"
    Write-Host "  -AllRules                 Install all rules"
    Write-Host "  -AllWorkflows             Install all workflows"
    Write-Host "  -Target <path>            Target project root directory (default: current directory)"
    Write-Host "  -Force                    Overwrite existing files without prompting"
    Write-Host "  -DryRun                   Preview actions without modifying any files"
    Write-Host "  -List                     List all available rules and workflows"
    Write-Host "  -Help                     Show this help message"
    Write-Host ""
    Write-Host "Examples:"
    Write-Host "  .\scripts\install.ps1 -All -Target C:\dev\my-app"
    Write-Host "  .\scripts\install.ps1 -Rule 02-security-and-secrets-guard -Workflow pr-security-review"
    Write-Host "  .\scripts\install.ps1 -All -Force"
}

if ($Help) {
    Show-Usage
    exit 0
}

if (-not $List -and -not $All -and -not $AllRules -and -not $AllWorkflows -and $Rule.Count -eq 0 -and $Workflow.Count -eq 0) {
    Write-Err "No playbook selected. Pass -All, -Rule <name>, -Workflow <name>, or -List."
    Show-Usage
    exit 1
}

$TempDir = $null
$SourceRoot = $null

try {
    if ($PSScriptRoot) {
        $CandidateRoot = Split-Path -Parent $PSScriptRoot
        if ((Test-Path (Join-Path $CandidateRoot ".agents\rules")) -and (Test-Path (Join-Path $CandidateRoot ".agents\workflows"))) {
            $SourceRoot = $CandidateRoot
        }
    }

    if (-not $SourceRoot) {
        if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
            Write-Err "git is required when running outside a cloned repository."
            exit 1
        }
        $TempDir = Join-Path ([System.IO.Path]::GetTempPath()) ("antigravity-playbook-" + [System.Guid]::NewGuid().ToString("N"))
        New-Item -ItemType Directory -Path $TempDir -Force | Out-Null
        Write-Info "Fetching playbooks from $RepoUrl ($RepoBranch)..."
        $RepoCloneDir = Join-Path $TempDir "repo"
        & git clone --depth 1 --branch $RepoBranch --quiet $RepoUrl $RepoCloneDir
        if ($LASTEXITCODE -ne 0) {
            Write-Err "Failed to clone $RepoUrl (exit code $LASTEXITCODE)."
            exit 1
        }
        $SourceRoot = $RepoCloneDir
    }

    if ($List) {
        Write-Host "Available Rules (.agents/rules/):" -ForegroundColor White
        Get-ChildItem -Path (Join-Path $SourceRoot ".agents\rules") -Filter "*.md" | Sort-Object Name | ForEach-Object {
            Write-Host "  - $($_.BaseName)"
        }
        Write-Host ""
        Write-Host "Available Workflows (.agents/workflows/):" -ForegroundColor White
        Get-ChildItem -Path (Join-Path $SourceRoot ".agents\workflows") -Filter "*.md" | Sort-Object Name | ForEach-Object {
            Write-Host "  - $($_.BaseName)"
        }
        exit 0
    }

    $RulesToInstall = New-Object System.Collections.Generic.List[string]
    $WorkflowsToInstall = New-Object System.Collections.Generic.List[string]

    foreach ($r in $Rule) {
        foreach ($part in ($r -split ',')) {
            $trimmed = $part.Trim()
            if ($trimmed) { $RulesToInstall.Add($trimmed) }
        }
    }
    foreach ($w in $Workflow) {
        foreach ($part in ($w -split ',')) {
            $trimmed = $part.Trim()
            if ($trimmed) { $WorkflowsToInstall.Add($trimmed) }
        }
    }

    if ($All -or $AllRules) {
        Get-ChildItem -Path (Join-Path $SourceRoot ".agents\rules") -Filter "*.md" | Sort-Object Name | ForEach-Object {
            $RulesToInstall.Add($_.BaseName)
        }
    }

    if ($All -or $AllWorkflows) {
        Get-ChildItem -Path (Join-Path $SourceRoot ".agents\workflows") -Filter "*.md" | Sort-Object Name | ForEach-Object {
            $WorkflowsToInstall.Add($_.BaseName)
        }
    }

    $script:Installed = 0
    $script:Skipped = 0
    $script:Failed = 0

    function Test-SafeName {
        param([string]$Name)
        if ($Name.Contains("..") -or $Name.Contains("/") -or $Name.Contains("\")) {
            Write-Err "Invalid playbook name (path separators not allowed): $Name"
            exit 1
        }
    }

    function Copy-PlaybookFile {
        param(
            [string]$Kind,
            [string]$RawName
        )
        Test-SafeName $RawName
        $CleanBase = if ($RawName.EndsWith(".md", [System.StringComparison]::OrdinalIgnoreCase)) {
            $RawName.Substring(0, $RawName.Length - 3)
        } else {
            $RawName
        }
        $FileName = "$CleanBase.md"
        $Src = Join-Path $SourceRoot (Join-Path ".agents" (Join-Path $Kind $FileName))
        $DstDir = Join-Path $Target (Join-Path ".agents" $Kind)
        $Dst = Join-Path $DstDir $FileName

        if (-not (Test-Path $Src -PathType Leaf)) {
            Write-Err "Not found in ${Kind}: $RawName (expected $FileName)"
            $script:Failed++
            return
        }

        if ((Test-Path $Dst -PathType Leaf) -and (-not $Force)) {
            if ($DryRun) {
                Write-Skip "[dry-run] Exists, would skip (use -Force to overwrite): $Dst"
                $script:Skipped++
                return
            }

            $CanPrompt = [Environment]::UserInteractive -and (-not [Console]::IsInputRedirected)
            if ($CanPrompt) {
                Write-Host "[exists] " -ForegroundColor Yellow -NoNewline
                $Reply = Read-Host "$Dst already exists. Overwrite? [y/N]"
                if ($Reply -notmatch '^(y|yes)$') {
                    Write-Skip "Kept existing file: $Dst"
                    $script:Skipped++
                    return
                }
            } else {
                Write-Skip "Exists, skipping (pass -Force to overwrite): $Dst"
                $script:Skipped++
                return
            }
        }

        if ($DryRun) {
            Write-Info "[dry-run] Would install $Kind/$FileName -> $Dst"
            $script:Installed++
            return
        }

        New-Item -ItemType Directory -Path $DstDir -Force | Out-Null
        Copy-Item -Path $Src -Destination $Dst -Force
        Write-Success "Installed $Kind/$FileName -> $Dst"
        $script:Installed++
    }

    $SeenRules = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($r in $RulesToInstall) {
        $key = $r -replace '\.md$', ''
        if ($SeenRules.Add($key)) {
            Copy-PlaybookFile -Kind "rules" -RawName $r
        }
    }

    $SeenWorkflows = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($w in $WorkflowsToInstall) {
        $key = $w -replace '\.md$', ''
        if ($SeenWorkflows.Add($key)) {
            Copy-PlaybookFile -Kind "workflows" -RawName $w
        }
    }

    Write-Host ""
    Write-Host "Summary: " -ForegroundColor White -NoNewline
    Write-Host "$($script:Installed) installed, $($script:Skipped) skipped, $($script:Failed) failed (target: $Target)"

    if ($script:Failed -gt 0) {
        exit 1
    }
}
finally {
    if ($TempDir -and (Test-Path $TempDir)) {
        Remove-Item -Path $TempDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}
