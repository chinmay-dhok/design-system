# Chinmay Dhok Design System & AI Agent Skills (v3.1 — Agentic Architect Edition)

Authoritative **Google Cloud Agentic Architect, 4-Pillar Security Console & Telemetry Dashboard** design system powering **[chinmaydhok.com](https://chinmaydhok.com/)**, **[app.chinmaydhok.com](https://app.chinmaydhok.com/)**, **[status.chinmaydhok.com](https://status.chinmaydhok.com/)**, companion academies (`learning.chinmaydhok.com`), Zero-Trust internal hubs (`hub.chinmaydhok.com`), print-to-PDF career artifacts, and automated cloud/AI cost monitors.

---

## What's New in v3.1 & v3.0 (December 2026 — Agentic Architect & WCAG AA Elevation)

- **Canonical [`DESIGN.md`](DESIGN.md) + WCAG 2.2 AA Solid CTAs:** Machine-readable `DESIGN.md` contract for Antigravity & Stitch, upgrading solid primary CTA pills and skip links to `#0b57d0` (`6.39:1` AA contrast with `#ffffff`), enforcing `>= 4.6:1` muted caption tokens, progressive `@view-transition { navigation: auto; }`, universal WAI-ARIA 9-dot Ecosystem Switchers, and mobile/PWA in-place link navigation.
- **Floating Pill Capsule Glass Header:** Sticky top navigation floats inside a `rounded-full` glass capsule (`backdrop-filter: blur(24px) saturate(1.18)`) with solid `#0b57d0` pill CTAs and high-contrast ghost buttons.
- **True Obsidian & Alabaster Architectural Banding:** Replaces navy-tinted dark surfaces with neutral obsidian (`#0a0b0d` canvas, `#111317` alternating band, `#15181d` / `#1b1f25` cards, `rgba(255,255,255,0.09)` hairlines) and crisp alabaster light mode (`#ffffff` / `#f4f5f6` / `#f5f6f8`, `rgba(0,0,0,0.09)` hairlines).
- **`Google Sans Flex` + `Google Sans Code` Pairing:** Pairs tight `-0.03em` `Google Sans Flex` display headings with uppercase `Google Sans Code` monospace kickers, stage indices (`STAGE 01`), and tabular telemetry readouts.
- **4-Column Hairline Quick-Facts Ledger & `.aaa-ring-text` Spectrum:** Full-bleed `border-y` 4-column `<dl>` ledger strip below heroes, selective 4-stop `.aaa-ring-text` gradient (`#ea4335 -> #d93b7a -> #8b3fe6 -> #4285f4`), 2px spectrum divider rules, 5-segment `conic-gradient` domain share rings, sticky split-column timelines, and `32px` architectural closing CTA banners.

## Highlights from v2.2 & v2.1

- **Self-Hosted Inline SVG Icon Sprite (`sessionStorage` Cached):** Eliminates external Material Symbols font dependencies in strict-CSP apps (`icons.js` / `data-icon` hydration with `sessionStorage` path cache) so icons never flash ligature text or fail offline.
- **Resilient Async UX Primitives:** Standardizes `AbortController` fetch timeouts (`8s` default, aborting superseded requests), `200ms` search input debounce, layout-stable `.skeleton` shimmer cards, and actionable `.state-box` retry panels.
- **Strict `script-src 'self'` Everywhere + XSS-Safe DOM Builders:** Zero inline `<script>` tags, zero inline `on*` attributes (delegated `data-*` listeners), `textContent` / `replaceChildren()` DOM construction, and a DOM-only Markdown viewer locked to same-origin `/apps/` paths.
- **Service Worker & Zero-Trust PWA Hardening:** Public PWAs guard cache writes strictly on `response.ok && response.status === 200` (bumping `CACHE_NAME` + `?v=N` in lockstep); private Zero-Trust SSO PWAs use a network-only `sw.js` with `Cache-Control: private, no-store` so authenticated responses are never cached on disk.
- **Live Feed Freshness & Glass Contrast Polish:** 6-hour scheduled JSON feed pattern with network-first fetch, live freshness badge, instant dark/light radar SVG contrast tokens, and focus-safe collapsed accordions.

## Highlights from v2.1 & v2.0

- **Cloud, AI & Cost Telemetry Dashboard Blueprint:** [`references/usage-dashboard-architecture.md`](references/usage-dashboard-architecture.md) and [`examples/usage-dashboard-starter.css`](examples/usage-dashboard-starter.css) — hero gauge, sticky pill tabs, `₹ INR / $ USD` currency toggle, actionable `RECOMMENDED` findings, 5-rung threshold ladders, circular SVG rings, inline spotlight drawers, sticky totals rows, and cost-capped (`maximum_bytes_billed`) read-only collector guardrails.
- **Official Google Typography & 4-Pillar Palette:** `Google Sans Flex` + `Google Sans` display/headings, `Roboto` body copy, `Roboto Mono` telemetry/code readouts, and semantic dark/light tokens for **CloudSec** (`--c-cloud`), **AppSec** (`--c-app`), **CodeSec** (`--c-code`), and **GRC & Privacy** (`--c-grc`).
- **Pure-CSS `[data-tip]` Contextual Tooltips:** Zero-JS, keyboard-accessible (`tabindex="0"` / `:focus-visible`) hover tooltips hidden on touch-only viewports.

---

## Reference Architecture

| Reference Doc | Scope |
| :--- | :--- |
| [`DESIGN.md`](DESIGN.md) | Canonical machine-readable brand, color, typography, layout, motion & a11y spec (`v3.1`) |
| [`dist/`](dist/) | Canonical strict-CSP shared bundle (`tokens.css`, `eco-nav.css`, `eco-nav.js`) + [`scripts/sync-ecosystem-ui.sh`](scripts/sync-ecosystem-ui.sh) |
| [`SKILL.md`](SKILL.md) | Master AI agent ruleset for Antigravity, Claude Code, Cursor, and Jules (`v3.1`) |
| [`references/web-design-tokens.md`](references/web-design-tokens.md) | M3 dark/light surfaces, 4-Pillar accents, typography scale & spring motion curves |
| [`references/component-patterns.md`](references/component-patterns.md) | Radar console, Bento impact cards, 4-Pillar tablist, SVG project cards & dual-cloud credential accordions |
| [`references/javascript-behaviors.md`](references/javascript-behaviors.md) | Delegated `data-*` events, `AbortController` timeouts, search debounce, inline SVG cache & `SecBot` live feed |
| [`references/gemini-sparks-architecture.md`](references/gemini-sparks-architecture.md) | Gemini Tasks / Sparks library & copyable system-architect prompt cards |
| [`references/pdf-artifact-guide.md`](references/pdf-artifact-guide.md) | Single-page Letter print CSS & Awesome-CV LaTeX resume conventions |
| [`references/usage-dashboard-architecture.md`](references/usage-dashboard-architecture.md) | Vendor-neutral cost/token/alert dashboard UX, dual-currency rules, read-only collector automation & query cost ceilings |
| [`examples/usage-dashboard-starter.css`](examples/usage-dashboard-starter.css) | Drop-in Material 3 dark/light dashboard grid, inline spotlight drawer, sticky totals & pure-CSS `[data-tip]` tooltip starter |
| [`references/pwa-config.md`](references/pwa-config.md) | Public App-Shell (`response.ok` guarded) vs. Private Zero-Trust Network-Only PWA & `_headers` templates |
| [`references/github-profile-guide.md`](references/github-profile-guide.md) | `chinmay-dhok/README.md` structure, badge palette & sanitized public metrics |

## License
MIT — Chinmay Dhok
