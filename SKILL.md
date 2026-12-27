---
name: chinmay-dhok-design-system
description: >-
  Authoritative v3.1 Cyber-Sapphire & Emerald Material 3 design system, strict-CSP engineering rules,
  and styling guide for Chinmay Dhok's portfolio ecosystem (chinmaydhok.com,
  academies, internal hubs, telemetry/cost dashboards, PDF career artifacts,
  GitHub profile README, Gemini Sparks, and LinkedIn content). Activate whenever
  generating, modifying, or reviewing any portfolio or companion web/PDF artifact.
---

# Chinmay Dhok — Design System Skill (v3.1 — Cyber-Sapphire & Emerald Edition)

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

### 2.1 Official Typography Stack (`v3.1`)
- **Display & UI Headings:** `'Google Sans Flex', 'Google Sans', ui-sans-serif, system-ui, sans-serif` (`600` weight, tight `-0.03em` tracking, `text-wrap: balance`, left-aligned solid-ink section headers)
- **Body Copy:** `'Google Sans Flex', 'Roboto', system-ui, sans-serif` (`400`–`500`, `1.56`–`1.62` line-height)
- **Eyebrows, Stage Indices, Code & Telemetry:** `'Google Sans Code', 'Roboto Mono', ui-monospace, monospace` (`uppercase`, `0.08em` tracking on kickers; `font-variant-numeric: tabular-nums` on figures)
- **Signature Spectrum Accent (`.aaa-ring-text` & `.aaa-spectrum-rule`):** Apply Chinmay's own Cyber-Sapphire → Sky-Cyan → Emerald gradient (`linear-gradient(95deg, #38bdf8 0%, #60a5fa 48%, #34d399 100%)` in dark mode; `linear-gradient(95deg, #0284c7 0%, #2563eb 50%, #059669 100%)` in light mode) **sparingly** — strictly on the Hero focal phrase and Closing CTA (`Architect it.`), never on every section `h2` — plus as a `2px` hairline bar inside domain-share cards and above footer copyright rows.
- **Icons:** Prefer **self-hosted inline SVG sprite paths** (`icons.js` / `data-icon` cached in `sessionStorage`) with distinct per-entity glyphs (never reuse generic 4-square `dashboard` boxes across distinct cards, never use raw OS cartoon emojis in curriculum UI, and never use `#0F172A` dark cutouts or `#F8FAFC` light-mode-invisible dots in inline SVGs). Where `Material Symbols Rounded` is used on public pages, load `FILL@0..1` and set `aria-hidden="true"` on decorative glyphs.

### 2.2 Core Midnight Slate & Cool Alabaster Architectural Tokens (`v3.1`)

| Token | Dark Default (`:root`) | Light (`[data-theme="light"]`) | Purpose |
| :--- | :--- | :--- | :--- |
| `--bg` | `#080c14` | `#f8fafc` | Primary midnight slate / cool alabaster canvas |
| `--bg-band` | `#0d1320` | `#f1f5f9` | Alternating `border-y` architectural band |
| `--surface` | `#111927` | `#ffffff` | `24px` bordered cards (`-3px` hover lift) |
| `--surface-variant` | `#172234` | `#e2e8f0` | Nested chips, code blocks, segmented tabs |
| `--text` | `#f1f5f9` | `#0f172a` | Primary high-contrast ink |
| `--text-secondary` | `#94a3b8` | `#475569` | Calm readable secondary copy |
| `--accent-solid` | `#2563eb` | `#2563eb` | Solid Sapphire pill CTA buttons (`#ffffff` text) |
| `--primary` | `#38bdf8` | `#0284c7` | Sky-Cyan interactive accents & monospace kickers |
| `--c-cloud` | `#38bdf8` | `#0284c7` | Pillar 1 — Cloud & Zero-Trust |
| `--c-app` | `#fb7185` | `#e11d48` | Pillar 2 — AppSec & VAPT |
| `--c-code` | `#34d399` | `#059669` | Pillar 3 — Code & Supply Chain |
| `--c-grc` | `#fbbf24` | `#d97706` | Pillar 4 — GRC & Privacy |
| `--border` | `rgba(148, 163, 184, 0.13)` | `rgba(15, 23, 42, 0.09)` | Crisp architectural hairlines |

> **Signature Layout Primitives (`v3.1`):**
> 1. **Floating Capsule Glass Navbar:** Sticky container (`padding-top: 0.75rem`) wrapping a `rounded-full` (`999px`) glass pill (`backdrop-filter: blur(24px) saturate(1.18)`).
> 2. **4-Column Hairline Quick-Facts Ledger:** `border-y` `var(--bg-band)` `<dl>` divided by `1px` vertical hairlines with `Google Sans Code` uppercase `<dt>` labels and `[ACTION ↓]` links.
> 3. **Sticky Split-Column Sections & Conic Domain Ring:** `0.84fr` sticky left column (`top: 104px`) paired with `1.16fr` right scrolling timeline/accordion, plus 5-segment `conic-gradient` domain share cards and `32px` closing CTA banners.
> 4. **Internal Subpage Rule:** Internal pages (`strategic-playbook.html`, `privacy.html`, `security.html`, `analytics.html`) MUST use the exact `shared-page.css` classes (`.navbar`, `.navbar-inner`, `.nav-brand`, `.page-hero`, `.page-eyebrow`, `.surface-card`, `.btn`).

### 2.3 Motion, Compact Card Scale & `[data-tip]` Tooltips
- **M3 Spring Curves:** Spatial `cubic-bezier(0.38, 1.21, 0.22, 1.00)`, Effects `cubic-bezier(0.34, 0.80, 0.34, 1.00)`, Standard `cubic-bezier(0.2, 0, 0, 1)`. Disable all animations under `@media (prefers-reduced-motion: reduce)`.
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
