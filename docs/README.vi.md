# Antigravity Agents Playbook

[![Validate Playbook Repository](https://github.com/OpenNovaryn/antigravity-agents-playbook/actions/workflows/validate-repo.yml/badge.svg)](https://github.com/OpenNovaryn/antigravity-agents-playbook/actions/workflows/validate-repo.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](../LICENSE)
[![IDE: Google Antigravity](https://img.shields.io/badge/IDE-Google%20Antigravity-4285F4.svg)](https://antigravity.google)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](../CONTRIBUTING.md)

[English](../README.md) | **Tiếng Việt** | [简体中文](./README.zh.md) | [日本語](./README.ja.md) | [Español](./README.es.md)

Bộ sưu tập gọn nhẹ, thực chiến và sẵn sàng dùng ngay gồm các quy tắc (`.agents/rules`), quy trình tự động hóa (`.agents/workflows`) và mẫu cấu hình MCP được thiết kế riêng cho **Google Antigravity IDE**.

Chỉ cần clone kho mã nguồn và sao chép bất kỳ quy tắc hoặc quy trình nào vào thư mục `.agents/` của dự án để nâng chuẩn kiến trúc mã nguồn, ngăn rò rỉ bí mật, tối ưu Docker/VPS, thiết kế giao diện Dark Mode chuẩn mực và tự động hóa tác vụ kỹ thuật hằng ngày.

---

## Cài đặt nhanh trong 1 lệnh (One-Line Quick Install)

Dùng script cài đặt không phụ thuộc thư viện ngoài trong [`scripts/`](../scripts/install.sh) để đưa ngay rule hoặc workflow vào dự án. Script tự động giữ nguyên (hoặc hỏi xác nhận) nếu tệp đã tồn tại, trừ khi bạn truyền `--force` / `-Force`.

### Linux / macOS / WSL (Bash)

```bash
# Clone và cài toàn bộ bộ playbook vào dự án
git clone https://github.com/OpenNovaryn/antigravity-agents-playbook.git && ./antigravity-agents-playbook/scripts/install.sh --all --target /duong/dan/toi/du-an-cua-ban

# Hoặc chỉ chọn các rule / workflow cần dùng
./antigravity-agents-playbook/scripts/install.sh \
  --rule 02-security-and-secrets-guard \
  --rule 06-database-and-migration-safety \
  --workflow pr-security-review \
  --target /duong/dan/toi/du-an-cua-ban

# Hoặc chạy trực tiếp không cần lưu bản clone
curl -fsSL https://raw.githubusercontent.com/OpenNovaryn/antigravity-agents-playbook/main/scripts/install.sh | bash -s -- --all --target .
```

### Windows (PowerShell)

```powershell
# Clone và cài toàn bộ bộ playbook vào dự án
git clone https://github.com/OpenNovaryn/antigravity-agents-playbook.git; .\antigravity-agents-playbook\scripts\install.ps1 -All -Target C:\duong\dan\toi\du-an-cua-ban

# Hoặc chỉ chọn các rule / workflow cần dùng
.\antigravity-agents-playbook\scripts\install.ps1 `
  -Rule 02-security-and-secrets-guard,06-database-and-migration-safety `
  -Workflow pr-security-review `
  -Target C:\duong\dan\toi\du-an-cua-ban

# Chạy thử không ghi file (-DryRun) hoặc ghi đè file cũ (-Force)
.\antigravity-agents-playbook\scripts\install.ps1 -All -Target . -DryRun
```

### Cấu hình MCP Server

Xem hướng dẫn tại [mcp-examples/README.md](../mcp-examples/README.md) và gộp các server cần thiết từ [mcp-examples/mcp_config.example.json](../mcp-examples/mcp_config.example.json) vào tệp cấu hình toàn cục của Antigravity (`~/.gemini/config/mcp_config.json` trên macOS/Linux hoặc `%USERPROFILE%\.gemini\config\mcp_config.json` trên Windows).

---

## Danh mục Playbook

### Quy tắc (`.agents/rules/`)

| Tệp | Chế độ kích hoạt | Mục đích |
| :--- | :--- | :--- |
| [01-clean-code-architecture.md](../.agents/rules/01-clean-code-architecture.md) | `always_on` | Kiến trúc mô-đun, định kiểu chặt chẽ, xử lý lỗi rõ ràng và chỉnh sửa tối giản đúng trọng tâm |
| [02-security-and-secrets-guard.md](../.agents/rules/02-security-and-secrets-guard.md) | `always_on` | Chống rò rỉ API key/secret, phòng chống SQL/command/XSS injection và thiết lập mặc định an toàn |
| [03-docker-and-vps-optimization.md](../.agents/rules/03-docker-and-vps-optimization.md) | `model_decision` | Dockerfile multi-stage, container non-root, giới hạn tài nguyên, xoay vòng log và bảo mật Linux VPS |
| [04-frontend-ui-darkmode.md](../.agents/rules/04-frontend-ui-darkmode.md) | `model_decision` | Hệ thống design token ưu tiên Dark Mode, độ tương phản WCAG AA, chuyển theme không nháy (zero-FOUC) và đầy đủ trạng thái UI |
| [05-api-rate-limit-and-error-handling.md](../.agents/rules/05-api-rate-limit-and-error-handling.md) | `model_decision` | Bắt buộc timeout, retry với exponential backoff + jitter, tôn trọng `Retry-After`, trả về lỗi có cấu trúc và không nuốt exception |
| [06-database-and-migration-safety.md](../.agents/rules/06-database-and-migration-safety.md) | `model_decision` | Bắt buộc parameterized query, ghi chú backup/rollback trước migration phá hủy, expand-and-contract và kiểm tra index/EXPLAIN |

### Quy trình (`.agents/workflows/`)

| Tệp | Mục đích |
| :--- | :--- |
| [auto-unit-test-generator.md](../.agents/workflows/auto-unit-test-generator.md) | Tự nhận diện test runner của dự án, sinh unit test ổn định (happy/boundary/error) và chạy kiểm chứng mã thoát |
| [git-conventional-commit.md](../.agents/workflows/git-conventional-commit.md) | Kiểm tra diff đã stage để tránh lộ secret hoặc trộn phạm vi, sau đó tạo commit chuẩn Conventional Commits 1.0.0 |
| [bug-root-cause-analyzer.md](../.agents/workflows/bug-root-cause-analyzer.md) | Tái hiện lỗi, kiểm chứng giả thuyết, khoanh vùng nguyên nhân gốc và đề xuất bản vá tối giản kèm regression test |
| [refactor-legacy-module.md](../.agents/workflows/refactor-legacy-module.md) | Khóa hành vi hiện tại bằng characterization test và tái cấu trúc từng bước nhỏ có kiểm chứng |
| [pr-security-review.md](../.agents/workflows/pr-security-review.md) | Rà soát bảo mật từng bước trên git diff/PR: rò rỉ secret, lỗ hổng injection, vượt quyền auth/IDOR và rủi ro dependency |
| [release-changelog-generator.md](../.agents/workflows/release-changelog-generator.md) | Phân tích lịch sử git commit từ tag gần nhất, đề xuất phiên bản SemVer và cập nhật release notes vào `CHANGELOG.md` |

### Script cài đặt (`scripts/`)

| Tệp | Nền tảng | Mục đích |
| :--- | :--- | :--- |
| [install.sh](../scripts/install.sh) | Linux / macOS / WSL | Script Bash cài nhanh hỗ trợ `--rule`, `--workflow`, `--all`, `--target`, `--force`, `--dry-run` và `--list` |
| [install.ps1](../scripts/install.ps1) | Windows (PowerShell) | Script PowerShell cài nhanh hỗ trợ `-Rule`, `-Workflow`, `-All`, `-Target`, `-Force`, `-DryRun` và `-List` |

### Mẫu cấu hình MCP (`mcp-examples/`)

| Tệp | Mục đích |
| :--- | :--- |
| [mcp_config.example.json](../mcp-examples/mcp_config.example.json) | Tệp mẫu `mcp_config.json` hợp lệ gồm Stdio (`filesystem`, `github`, `postgres`, `sqlite`) và Streamable HTTP |
| [README.md](../mcp-examples/README.md) | Hướng dẫn cài đặt, giải thích giao thức Stdio / Streamable HTTP và checklist bảo mật đặc quyền tối thiểu |

---

## Cách Google Antigravity nạp các tệp này

- **Tự động phát hiện theo workspace**: Antigravity duyệt ngược từ thư mục làm việc hiện tại lên gốc git và nạp quy tắc từ `.agents/rules/*.md` (cùng với `GEMINI.md` / `AGENTS.md`).
- **Nạp ngữ cảnh thông minh (Progressive Disclosure)**: Quy tắc `trigger: always_on` được nạp mặc định; quy tắc `trigger: model_decision` chỉ được kích hoạt khi tác vụ liên quan để tiết kiệm ngân sách token.
- **Tối ưu dung lượng**: Mỗi tệp quy tắc luôn gọn nhẹ, nằm rất thấp dưới giới hạn `24 KB`/tệp và ngân sách tổng `20,000` token của Antigravity.
- **Tương thích Skills**: Các phiên bản Antigravity mới hỗ trợ thêm cấu trúc `.agents/skills/<name>/SKILL.md`. Mọi workflow trong `.agents/workflows/` đều có sẵn YAML frontmatter `name` và `description` chuẩn để bạn dùng trực tiếp hoặc chuyển đổi sang Skills dễ dàng.

---

## Đóng góp, Lịch sử phiên bản & Giấy phép

Mọi đóng góp đều được chào đón! Xem hướng dẫn tại [CONTRIBUTING.md](../CONTRIBUTING.md), báo lỗi qua [Bug Report](../.github/ISSUE_TEMPLATE/bug-report.md), đề xuất playbook mới qua [Submit New Playbook](../.github/ISSUE_TEMPLATE/submit-new-playbook.md) và theo dõi thay đổi tại [CHANGELOG.md](../CHANGELOG.md).

Phát hành theo [Giấy phép MIT](../LICENSE) (2026).
