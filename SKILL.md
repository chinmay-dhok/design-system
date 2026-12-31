---
name: chinmay-dhok-design-system
description: Authoritative v3.1 Agentic Architect Material 3 design system, DESIGN.md token contract, strict-CSP engineering rules, and styling guide for Chinmay Dhok's portfolio ecosystem (chinmaydhok.com, app.chinmaydhok.com, academies, internal hubs, telemetry/cost dashboards, PDF career artifacts, GitHub profile README, Gemini Sparks, and LinkedIn). Activate when generating, modifying, or reviewing any portfolio or companion web/PDF artifact.
---

# Chinmay Dhok — Design System Skill (v3.1 — Agentic Architect Edition)

> **Purpose:** Single source of truth for design tokens, component patterns, strict-CSP JavaScript architecture, PWA caching, telemetry dashboards, and sanitized content voice across Chinmay Dhok's ecosystem. Treat these rules as **non-negotiable constraints**.

## When to Activate

- Creating or editing pages on `chinmay-dhok.github.io` (`index.html`, `strategic-playbook.html`, `job-prep.html`, `cover-letter.html`, `gemini-spark.html`, `sparks/*.html`, `privacy.html`, `security.html`, `analytics.html`)
- Updating companion academies (`learning.chinmaydhok.com`, `bootcamp.chinmaydhok.com`) or private Zero-Trust hubs/monitors
- Building Cloud, AI, quota, or cost telemetry dashboards (see [`references/usage-dashboard-architecture.md`](references/usage-dashboard-architecture.md) and [`examples/usage-dashboard-starter.css`](examples/usage-dashboard-starter.css))
- Generating resumes or cover letters (`Chinmay_Dhok_Resume_2026.pdf`, `Chinmay_Dhok_Cover_Letter.pdf`)
- Updating `chinmay-dhok/README.md` or drafting LinkedIn posts

---

## 1. Ecosystem Architecture

```text
chinmaydhok.com (chinmay-dhok.github.io)   ← Flagship M3 4-Pillar Security Console
├── index.html                             ← Hero radar, Measured Impact, 4-Pillar tabs, Projects, Certs, Docs
├── strategic-playbook.html                ← Executive Security & AI Playbook (shared-page.css)
├── job-prep.html                          ← Live DNS/DMARC DoH Auditor & Role Intelligence Studio
├── cover-letter.html                      ← Interactive web cover letter
├── gemini-spark.html + sparks/*.html      ← 8 Gemini Task / Spark automation blueprints
├── privacy.html · security.html           ← Transparent privacy notice & RFC 9116 disclosure policy
├── analytics.html                         ← Token-gated Cloudflare Worker + D1 telemetry studio
├── portfolio.css · shared-page.css        ← Core M3 dark/light tokens, glassmorphism & [data-tip] tooltips
├── portfolio.js · shared-page.js · secbot.js ← Zero-inline-JS modules + 6h live CISA/THN SecBot mascot
├── service-worker.js · _headers · server.js ← Guarded App-Shell SW + strict edge/Cloud Run headers
└── Chinmay_Dhok_Resume_2026.pdf · Chinmay_Dhok_Cover_Letter.pdf

learning.chinmaydhok.com (learning)        ← CyberSkills 113h Cybersecurity & Cloud Academy
bootcamp.chinmaydhok.com (marsh-de-...)    ← DataSkills 10-Module Medallion Data Engineering Academy
```

---

## 2. Typography, Color & 4-Pillar Tokens (Material 3)

### 2.1 Official Typography Stack (`v3.0`)
- **Display & UI Headings:** `'Google Sans Flex', 'Google Sans', ui-sans-serif, system-ui, sans-serif` (`600` weight, tight `-0.03em` tracking, `text-wrap: balance`, left-aligned section headers)
- **Body Copy:** `'Google Sans Flex', 'Roboto', system-ui, sans-serif` (`400`–`500`, `1.56`–`1.62` line-height)
- **Eyebrows, Stage Indices, Code & Telemetry:** `'Google Sans Code', 'Roboto Mono', ui-monospace, monospace` (`uppercase`, `0.08em` tracking on kickers; `font-variant-numeric: tabular-nums` on figures)
- **Signature Spectrum Accent (`.aaa-ring-text` & `.aaa-spectrum-rule`):** Apply `linear-gradient(90deg, #ea4335 0%, #d93b7a 30%, #8b3fe6 64%, #4285f4 100%)` selectively to 1–3 key words per heading and as a `2px` hairline bar inside domain-share cards and above footer copyright rows.
- **Icons:** Prefer **self-hosted inline SVG sprite paths** (`icons.js` / `data-icon` cached in `sessionStorage`) so icons never flash ligature text or depend on external font CDNs. Where `Material Symbols Rounded` is used on public pages, always set `aria-hidden="true"` on decorative glyphs.

### 2.2 Core Obsidian & Alabaster Architectural Tokens (`v3.0`)

| Token | Dark Default (`:root`) | Light (`[data-theme="light"]`) | Purpose |
| :--- | :--- | :--- | :--- |
| `--bg` | `#0a0b0d` | `#ffffff` / `#f4f5f6` | Primary obsidian / alabaster canvas |
| `--bg-band` | `#111317` | `#f4f5f6` | Alternating `border-y` architectural band |
| `--surface` | `#15181d` | `#f5f6f8` / `#ffffff` | `24px` bordered cards (`-3px` hover lift) |
| `--surface-variant` | `#1b1f25` | `#eceff4` | Nested chips, code blocks, segmented tabs |
| `--text` | `#f2f3f5` | `#1e1e1e` | Primary high-contrast ink |
| `--text-secondary` | `#a3a9b2` | `#595e66` | Calm readable secondary copy (`>= 6.2:1`) |
| `--muted` | `#8e96a3` | `#586475` | Captions & metadata (`>= 4.6:1` WCAG AA) |
| `--accent-solid` | `#0b57d0` | `#0b57d0` | Solid pill CTA buttons & `.skip-link` (`#ffffff` ink, `6.39:1` AA) |
| `--primary` | `#8ab4f8` | `#0b57d0` | Interactive accents & monospace kickers |
| `--c-cloud` | `#60a5fa` / `#8ab4f8` | `#0b57d0` | Pillar 1 — Cloud & Zero-Trust |
| `--c-app` | `#f28b82` | `#c5221f` | Pillar 2 — AppSec & VAPT |
| `--c-code` | `#81c995` | `#137333` | Pillar 3 — Code & Supply Chain |
| `--c-grc` | `#fdd663` | `#b06000` | Pillar 4 — GRC & Privacy |
| `--border` | `rgba(255, 255, 255, 0.09)` | `rgba(0, 0, 0, 0.09)` | Crisp architectural hairlines |

> **Signature Layout Primitives (`v3.0`):**
> 1. **Floating Capsule Glass Navbar:** Sticky container (`padding-top: 0.75rem`) wrapping a `rounded-full` (`999px`) glass pill (`backdrop-filter: blur(24px) saturate(1.18)`).
> 2. **4-Column Hairline Quick-Facts Ledger:** `border-y` `var(--bg-band)` `<dl>` divided by `1px` vertical hairlines with `Google Sans Code` uppercase `<dt>` labels and `[ACTION ↓]` links.
> 3. **Sticky Split-Column Sections & Conic Domain Ring:** `0.84fr` sticky left column (`top: 104px`) paired with `1.16fr` right scrolling timeline/accordion, plus 5-segment `conic-gradient` domain share cards and `32px` closing CTA banners.
> 4. **Internal Subpage Rule:** Internal pages (`strategic-playbook.html`, `privacy.html`, `security.html`, `analytics.html`) MUST use the exact `shared-page.css` classes (`.navbar`, `.navbar-inner`, `.nav-brand`, `.page-hero`, `.page-eyebrow`, `.surface-card`, `.btn`).

### 2.3 Motion, Progressive View Transitions, Compact Card Scale & `[data-tip]` Tooltips
- **M3 Spring Curves & View Transitions:** Spatial `cubic-bezier(0.38, 1.21, 0.22, 1.00)`, Effects `cubic-bezier(0.34, 0.80, 0.34, 1.00)`, Standard `cubic-bezier(0.2, 0, 0, 1)`. Opt into progressive cross-document transitions via `@media (prefers-reduced-motion: no-preference) { @view-transition { navigation: auto; } }`, never use `transition: all`, and disable animations under `@media (prefers-reduced-motion: reduce)`.
- **Mobile & PWA Navigation Hygiene:** Mount the WAI-ARIA 9-dot Ecosystem Switcher across all web properties (natural forward `Tab` close, zero focus trap) and strip `target="_blank"` on mobile/coarse-pointer/standalone-PWA viewports so cross-app jumps navigate in-place.
- **Compact Unified Density:** Keep impact/KPI grids uniform in height; place deep details inside keyboard-accessible accordions (`aria-expanded` + `hidden`/`inert` when collapsed so hidden links never trap Tab focus) or inline spotlight drawers.
- **Pure-CSS `[data-tip]` Tooltips:** Attach `data-tip="..."` + `tabindex="0"` for contextual hover/focus hints; ensure parent containers keep `overflow: visible` and hide tooltips on `@media (hover: none)`.

---

## 3. Strict CSP, Async Resilience & PWA Rules (CRITICAL)

1. **Strict Content-Security-Policy (`script-src 'self'`):**
   - **Zero inline `<script>` blocks** and **zero inline `on*=` attributes** (`onclick`, `oninput`, `onchange`) in HTML or JS templates. Bind events via delegated `data-*` listeners in external `.js` files.
   - All `target="_blank"` links MUST carry `rel="noopener noreferrer"`.
   - Build dynamic DOM nodes with `document.createElement`, `textContent`, and `replaceChildren()` — never inject untrusted strings into `innerHTML`.
   - Keep `_headers` and `server.js` security headers in 100% parity (`CSP`, `HSTS preload`, `X-Frame-Options`, `X-Content-Type-Options: nosniff`, `Referrer-Policy`, `Permissions-Policy`, `Cross-Origin-Opener-Policy: same-origin`).
2. **Async Fetch Resilience (`v2.2` Standard):**
   - Wrap every `fetch()` in an `AbortController` timeout (`8000ms` default) and abort superseded in-flight requests when filters change.
   - Debounce live search inputs (`200ms`).
   - Show layout-stable `.skeleton` placeholders while loading and an explicit `.state-box` with a **`Retry`** button on failure (never fail silently or display a misleading `0`).
3. **Service Worker Cache Discipline:**
   - **Public PWAs:** HTML is Network-First; CSS/JS are Cache-First. **Always bump `CACHE_NAME` in `service-worker.js` AND `?v=N` query strings in HTML together**, and only cache responses where `response.ok && response.status === 200`.
   - **Private Zero-Trust PWAs:** Use a **network-only** `sw.js` + `Cache-Control: private, no-store` + `crossorigin="use-credentials"` on `manifest.webmanifest` so authenticated SSO content is never persisted in browser cache.

---

## 4. Telemetry & Cost Dashboards (`v2.1`–`v2.2`)

Follow [`references/usage-dashboard-architecture.md`](references/usage-dashboard-architecture.md) and [`examples/usage-dashboard-starter.css`](examples/usage-dashboard-starter.css):
- **5-Second Hierarchy:** Hero Summary + Gauge Ring → Sticky Pill Bar (`₹ INR / $ USD`, Filters, CSV) → Actionable Findings with `RECOMMENDED` callouts → 4 Compact KPI Cards → Clickable Asset Grid + Inline Spotlight Drawer → Explore Chart/Table (`View as table` toggle + sticky Totals row).
- **Collector Guardrails:** Non-interactive CLI (`CLOUDSDK_CORE_DISABLE_PROMPTS=1`), warehouse byte caps (`--maximum_bytes_billed`), explicit per-source health (`ok` / `pending` / `manual` / `error`), and strict `PRIVATE` repo isolation for real personal project/billing metadata.

---

## 5. Content Voice, Sanitization & Career Artifacts

- **Positioning:** *IT & Multi-Cloud Operations → Full-Spectrum 4-Pillar Security (CloudSec, AppSec, CodeSec, GRC & Privacy) + Hands-On AI Builder.*
- **Strict Sanitization & Humble Phrasing:** Never publish employer/client names, internal project IDs, billing IDs, or unverified internal counts in public repos or resumes. Use humble, accurate phrasing (*"hundreds of repositories"*, *"large global workforce"*, *"dozens of ISMS policies"*, *"zero major non-conformities"*).
- **Resumes & Cover Letters:** Maintain crisp 2-page modern resume (`Chinmay_Dhok_Resume_2026.pdf`) and 1-page split cover letter (`Chinmay_Dhok_Cover_Letter.pdf`) referencing only verified public links and credentials.
- **GitHub Profile (`chinmay-dhok/README.md`):** Preserve the waving `capsule-render` header, 3-column Technical Arsenal table, Live Academies table, Public Toolkits/Builds tables, and collapsible Certifications block.
