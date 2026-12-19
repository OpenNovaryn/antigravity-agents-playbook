---
trigger: model_decision
description: Apply when building or styling web frontend components, CSS/Tailwind design systems, themes, or dark-mode user interfaces.
---

# Frontend UI & Dark-Mode Engineering

Apply these standards when authoring UI components, stylesheets, design tokens, or dark-mode themes.

## 1. Token-First Architecture
- **Semantic CSS Variables**: Define design tokens as semantic custom properties (`--bg-canvas`, `--bg-surface`, `--bg-elevated`, `--border-subtle`, `--text-primary`, `--text-secondary`, `--accent-primary`) rather than scattering raw hex colors across components.
- **Single Source of Truth**: Drive both light and dark modes from the same semantic token layer (e.g. `:root` and `[data-theme="dark"]` / `.dark`) so components rarely need manual dark-mode overrides.

## 2. Dark-Mode Craftsmanship
- **Avoid Pure Black & Pure White**: Pure `#000000` backgrounds with `#FFFFFF` text cause visual halation and eye strain. Prefer deep neutral surfaces (`#0B0D12`–`#12151C`) with crisp off-white primary text (`#ECEFF4`–`#F3F4F6`) and muted secondary text (`#9CA3AF`–`#A1A8B8`).
- **Elevation via Surface Luminance**: In dark mode, drop shadows are subtle. Express visual hierarchy by stepping surface lightness slightly upward for cards, modals, popovers, and dropdowns, paired with 1px hairline borders (`rgba(255, 255, 255, 0.08)`).
- **Desaturated Accents**: Slightly reduce saturation of vibrant brand/status colors in dark mode so buttons, badges, and alerts stay legible without vibrating against dark surfaces.
- **Strict Contrast Compliance**: Maintain WCAG 2.2 AA contrast ratios at minimum — `4.5:1` for normal body text and `3:1` for large text, icons, and interactive borders.

## 3. Theme Switching & Zero-FOUC
- **Respect System Preference**: Default to `prefers-color-scheme`, allow an explicit user toggle (System / Light / Dark), and persist the choice in `localStorage` or a cookie.
- **Prevent Flash of Unstyled Theme**: Apply the saved theme attribute in a minimal blocking inline script before first paint (or via SSR cookie) and set `color-scheme: dark light` so native scrollbars and form controls match immediately.

## 4. Interaction, Accessibility & States
- **Complete UI States**: Every data-driven view must handle loading (skeleton or subtle spinner), empty, error (with recovery action), and populated states cleanly.
- **Keyboard & Focus Visibility**: Preserve native semantic elements (`<button>`, `<a>`, `<dialog>`), support full keyboard navigation, and render unmistakable `:focus-visible` outlines.
- **Reduced Motion**: Wrap non-essential transitions and animations in `@media (prefers-reduced-motion: no-preference)` or respect `prefers-reduced-motion: reduce`.
- **Responsive & Typographic Polish**: Use a consistent spacing scale, fluid responsive layouts without horizontal overflow, and `font-variant-numeric: tabular-nums` for counters, prices, timestamps, and tables.
