---
name: Chinmay Dhok Ecosystem Design System
version: "3.1"
edition: Agentic Architect & Zero-Trust Console
status: canonical
theme_modes:
  - dark (default)
  - light
wcag_target: AA (4.5:1 normal text, 3:1 large text & UI controls)
---

# DESIGN.md — Chinmay Dhok Ecosystem (v3.1)

Canonical visual, typographic, spatial, accessibility, and strict-CSP architecture shared across `chinmaydhok.com` (Portfolio), `app.chinmaydhok.com` (Chinmay Ecosystem OS), `hub.chinmaydhok.com` (Zero-Trust Hub, VAPT v8.1, Cost Monitor, Analytics, Roadmap), `learning.chinmaydhok.com` (CyberSkills, ISC2 9-Cert Studio, Data Engineering Medallion), and `status.chinmaydhok.com` (24/7 Live Uptime).

---

## 1. Aesthetic Direction & Core Principles

- **Architectural Obsidian & Alabaster:** True neutral obsidian (`#0a0b0d`) in dark mode and crisp alabaster (`#ffffff` / `#f4f5f6`) in light mode, separated by `1px` `rgba(..., 0.09)` hairlines rather than heavy drop shadows or purple-tinted AI gradients.
- **5-Second Executive Hierarchy:** Every dashboard leads with live health/posture telemetry, a sticky capsule action bar, scannable 4-column metric bands, and progressive disclosure (accordions or inline drawers).
- **WCAG 2.2 AA Contrast by Construction:** Solid primary CTA pills use `#0b57d0` with `#ffffff` ink (`6.39:1` contrast in both dark and light themes). Muted secondary copy never drops below `#8e96a3` on dark cards (`>= 4.6:1`) or `#586475` on light cards (`>= 5.1:1`).
- **Zero-Trust Strict CSP (`script-src 'self'`):** Zero inline `<script>`, zero `on*=` attributes, zero `style=` attributes on strict-CSP pages, and zero `.innerHTML` on dynamic strings (`createElement` + `textContent` + `replaceChildren` or `DOMPurify`-equivalent tag/attribute allowlist sanitizers).

---

## 2. Color Palette & Semantic Tokens

### 2.1 Surface, Ink & Border Tokens

| Token | Dark Default (`:root`) | Light (`[data-theme="light"]`) | Contrast / Usage |
| :--- | :--- | :--- | :--- |
| `--bg` | `#0a0b0d` | `#ffffff` | Root page canvas |
| `--bg-band` | `#111317` | `#f4f5f6` | Alternating `border-y` architectural section bands |
| `--surface` | `#15181d` | `#f5f6f8` | Primary `20px`–`24px` cards and panels |
| `--surface-variant` | `#1b1f25` | `#eceff4` | Code blocks, chips, segmented controls, table headers |
| `--text` | `#f2f3f5` | `#1e1e1e` | Primary headings and body ink (`>= 14.5:1`) |
| `--text-secondary` | `#a3a9b2` | `#595e66` | Standard secondary body copy (`>= 6.2:1`) |
| `--muted` | `#8e96a3` | `#586475` | Captions, metadata, timestamps (`>= 4.6:1` WCAG AA) |
| `--border` | `rgba(255, 255, 255, 0.09)` | `rgba(0, 0, 0, 0.09)` | Crisp `1px` architectural hairlines |
| `--border-strong` | `rgba(255, 255, 255, 0.18)` | `rgba(0, 0, 0, 0.18)` | Hover/active card outlines and input borders |

### 2.2 Action & 4-Pillar Security Accents

| Token | Dark Default (`:root`) | Light (`[data-theme="light"]`) | Usage |
| :--- | :--- | :--- | :--- |
| `--accent-solid` | `#0b57d0` | `#0b57d0` | Solid primary CTA pills & `.skip-link` with `#ffffff` ink (`6.39:1` AA) |
| `--accent-solid-hover` | `#1b66de` | `#0842a0` | Hover state on solid primary buttons |
| `--primary` | `#8ab4f8` | `#0b57d0` | Interactive links, active tab indicators, monospace kickers |
| `--c-cloud` | `#8ab4f8` | `#0b57d0` | Pillar 1 — Cloud & Zero-Trust Architecture |
| `--c-app` | `#f28b82` | `#c5221f` | Pillar 2 — Application Security & VAPT |
| `--c-code` | `#81c995` | `#137333` | Pillar 3 — Code & Supply Chain Security / Operational Up |
| `--c-grc` | `#fdd663` | `#b06000` | Pillar 4 — GRC, Audit & Privacy / Warning State |

### 2.3 Signature Spectrum Accent

- **Gradient Rule (`.aaa-ring-text` / `.aaa-spectrum-rule`):**
  `linear-gradient(90deg, #ea4335 0%, #d93b7a 30%, #8b3fe6 64%, #4285f4 100%)`
- Reserve for **1–3 key words** in hero headings and `2px` hairline accents above footer ledgers or domain-share rings. Never fill full card backgrounds with multi-stop gradients.

---

## 3. Typography & Numeric Discipline

- **Display & UI Headings:** `'Google Sans Flex', 'Google Sans', ui-sans-serif, system-ui, sans-serif`
  - Hero `h1`: `clamp(2rem, 4.2vw, 3.5rem)`, weight `600`–`700`, tracking `-0.03em`, `line-height: 1.08`, `text-wrap: balance`.
  - Section `h2`: `clamp(1.45rem, 2.4vw, 2.15rem)`, weight `600`, tracking `-0.025em`, left-aligned.
  - Card `h3`: `1.05rem`–`1.2rem`, weight `600`, sequential heading hierarchy (never skip `h1 -> h3` or `h2 -> h4`).
- **Body Copy:** `'Google Sans Flex', 'Roboto', system-ui, sans-serif`
  - Base `1rem` (`16px`), `line-height: 1.6`, max measure `68ch`.
- **Monospace Kickers, Code & Telemetry:** `'Google Sans Code', 'Roboto Mono', ui-monospace, monospace`
  - Eyebrow kickers: `0.75rem`, weight `600`, `text-transform: uppercase`, `letter-spacing: 0.08em`.
  - Metrics, latencies, currencies & percentages: always apply `font-variant-numeric: tabular-nums`.

---

## 4. Layout, Spacing & Responsive Breakpoints

- **Container Scale:** Max width `1240px` (`1380px` on multi-pane workspace consoles) with `clamp(16px, 4vw, 32px)` horizontal padding.
- **Radius Scale:**
  - Pills, buttons, chips, navbar capsule: `999px`
  - Primary cards & modals: `20px`–`24px`
  - Hero / closing architectural banners: `28px`–`32px`
  - Nested inputs & code blocks: `12px`–`14px`
- **Zero Horizontal Overflow Contract (`390×844` Mobile Baseline):**
  - Root `html, body { overflow-x: clip; }` (never `overflow-x: hidden` on elements that break `position: sticky`).
  - Flex/grid children carrying dynamic text or code use `min-inline-size: 0`.
  - Wide telemetry tables wrap inside `.table-scroll { overflow-x: auto; -webkit-overflow-scrolling: touch; }`.
- **Touch Target Minimums (`@media (pointer: coarse)` / `<= 768px`):**
  - Icon buttons, 9-dot Ecosystem Switcher triggers, theme toggles, and bottom-dock items maintain `>= 40×40px` (`44×44px` preferred) hit areas with `>= 8px` separation.

---

## 5. Signature Components & Navigation Rules

1. **Skip Link & Semantic Landmarks:**
   - Every HTML document begins with `<a class="skip-link" href="#main-content">Skip to main content</a>` (`#0b57d0` pill revealed on `:focus-visible`), exactly one `<main id="main-content">`, and one primary `<h1>`.
2. **Floating Glass Navbar & Universal 9-Dot Ecosystem Switcher:**
   - Sticky top capsule (`backdrop-filter: blur(24px) saturate(1.18)`).
   - Every app header mounts the WAI-ARIA **9-Dot Ecosystem Switcher** (`aria-haspopup="menu"`, `aria-expanded`, `ArrowDown`/`ArrowUp`/`Home`/`End`/`Escape`, natural forward `Tab` close without focus traps, and `Shift+Tab` restore) linking `Chinmay OS`, `Portfolio`, `Private Hub`, `CyberSkills`, `ISC2 Studio`, `Data DE`, `VAPT Plan`, `Cost Monitor`, and `Live Status`.
3. **Mobile & Installed-PWA Smart Link Rule:**
   - On mobile viewports (`<= 820px` or `pointer: coarse`), Android, or standalone installed PWAs (`display-mode: standalone`), cross-app ecosystem links navigate **in-place** (stripping `target="_blank"`) so users are never stranded in duplicate mobile browser tabs.
4. **Mobile Bottom Dock (`<= 820px`):**
   - Multi-view apps (`Chinmay OS`, `CyberSkills`) surface a 5-tab frosted bottom dock (`padding-bottom: env(safe-area-inset-bottom)`) while reserving adequate bottom padding on `<main>` so cards and FABs never collide.

---

## 6. Motion & Progressive View Transitions

- **Cross-Document View Transitions:** Enabled progressively inside `@media (prefers-reduced-motion: no-preference) { @view-transition { navigation: auto; } }`.
- **Explicit Property Transitions Only:** Transition specific properties (`transform`, `opacity`, `border-color`, `background-color`, `color`) using M3 curves (`cubic-bezier(0.2, 0, 0, 1)`). Never use `transition: all`.
- **Reduced Motion Respect:** Under `@media (prefers-reduced-motion: reduce)`, disable decorative keyframe animations and smooth-scroll jumps.
