# GitHub Profile README Guide (v3.2 — Self-Hosted Dual-Theme SVGs)

Rules for maintaining the `chinmay-dhok/chinmay-dhok` profile repository (`README.md`, `assets/*.svg`, `scripts/`, and `.github/workflows/`).

> **Zero External Widget Policy:** Do **not** embed `capsule-render.vercel.app`, `github-readme-streak-stats.herokuapp.com`, `github-readme-stats.vercel.app`, or `img.shields.io`. All visuals are **self-hosted dual-theme SVGs** committed inside `assets/` and rendered via GitHub's native `<picture><source media="(prefers-color-scheme: dark)">` element.

---

## Structure (Top to Bottom)

1. **Dual-Theme Hero Card** — `./assets/hero-{dark,light}.svg` (`900×214`, obsidian `#0a0b0d` / alabaster `#f8f9fb`, shield-spark emblem from `chinmaydhok.com/icons/logo.svg`, orbital hairlines, `2px` 4-stop spectrum rule `#ea4335 → #d93b7a → #8b3fe6 → #4285f4`).
2. **WCAG AA CTA Pill Row** — Self-hosted `36px` SVG pills (`#0b57d0` primary with `#ffffff` ink `6.39:1` AA on `chinmaydhok.com`; architectural hairline pills for `Cyber Safety Check`, `Live Status · 8/8`, `Google Skills`, `LinkedIn`, and `Email`).
3. **4-Column Quick-Facts Ledger** — `./assets/ledger-{dark,light}.svg` (`900×106`, hairline dividers, tabular metrics: `6+ yrs`, `ISO & SOC 2`, `22 + 8`, `8 / 8 Up`).
4. **Concise Executive Summary** — 2 short paragraphs in real Markdown text (humble phrasing, zero buzzword soup, no employer names).
5. **Four-Pillar Security Architecture** — `./assets/pillars-{dark,light}.svg` (`900×200`, `#8ab4f8`/`#0b57d0` CloudSec · `#f28b82`/`#c5221f` AppSec · `#81c995`/`#137333` CodeSec · `#fdd663`/`#945200` GRC & AI) paired with a `<details>` searchable text stack table.
6. **Selected Work — Flagship Public Platforms (Spotlight)** — 3 side-by-side clickable SVG cards (`width="32%"` inside `<p align="center">`, never inside a bordered `<table>`) mirroring `chinmaydhok.com`'s Editorial Spotlight wireframes (`Security Portfolio`, `Cyber Safety Check`, `Live Status Monitor`).
7. **Public Toolkits & Engineering Builds** — Flat Hairline Index Markdown table (public repos only; use `<code>SOC&nbsp;2</code>` for multi-word tags so they never wrap mid-badge).
8. **Private Zero-Trust & Invite-Only Labs** — Tucked cleanly inside a collapsed `<details>` block so public visitors are never bounced into Cloudflare Access SSO walls at the top of the profile.
9. **Verified Credentials** — Summary bullets + `<details>` accordions for Google Skills badges and Microsoft certifications.
10. **Self-Hosted GitHub Activity Heatmap** — `./assets/activity-{dark,light}.svg` (`900×258`, 53×7 rounded heatmap + 6-metric ledger), regenerated daily by `.github/workflows/update-activity.yml` (`scripts/generate_activity_svg.py`) with empty-response overwrite protection.
11. **Spectrum Hairline Footer** — `./assets/divider-{dark,light}.svg` + quiet `<sub>` attribution and link to `./SECURITY.md`.

---

## Color & Typography Contract (DESIGN.md v3.1)

| Role | Dark (`#0d1117` GitHub canvas) | Light (`#ffffff` GitHub canvas) |
| :--- | :--- | :--- |
| Card canvas | `#0a0b0d` / `#15181d` | `#f8f9fb` / `#ffffff` |
| Hairline border | `rgba(255,255,255,0.10)` | `rgba(0,0,0,0.10)` |
| Primary ink | `#f2f3f5` | `#1e1e1e` |
| Secondary / Muted | `#a3a9b2` / `#8e96a3` | `#595e66` / `#586475` |
| Solid primary CTA | `#0b57d0` (`#ffffff` ink) | `#0b57d0` (`#ffffff` ink) |
| 4-Pillar accents | `#8ab4f8` · `#f28b82` · `#81c995` · `#fdd663` | `#0b57d0` · `#c5221f` · `#137333` · `#945200` |
| Spectrum rule | `linear-gradient(90deg, #ea4335 0%, #d93b7a 30%, #8b3fe6 64%, #4285f4 100%)` | Same |

- Because SVG `<img>` elements cannot load Google Fonts, always list `'Google Sans Flex','Google Sans'` and `'Google Sans Code'` first with crisp cross-platform system fallbacks.

---

## Automation, Hygiene & Accessibility Rules

1. **Every SVG must include `<title>` and `<desc>`** and contain zero `<script>`, inline `on*` handlers, or external URLs (only `xmlns="http://www.w3.org/2000/svg"`).
2. **Every `<img>` in `README.md` must have a non-empty `alt` attribute** and reference a local file that exists in `assets/`.
3. **SHA-pin all GitHub Actions workflows** and keep `scripts/check_hygiene.py` passing on every push and PR via `.github/workflows/hygiene.yml`.
4. **Update generators instead of hand-editing SVGs:**
   - Static brand SVGs: `python3 scripts/generate_brand_svgs.py`
   - Contribution heatmap SVGs: `python3 scripts/generate_activity_svg.py --login chinmay-dhok`
   - Hygiene gate: `python3 scripts/check_hygiene.py`
5. **Visually inspect both GitHub Dark (`#0d1117`) and Light (`#ffffff`) renders** in headless Chrome before merging visual updates.
