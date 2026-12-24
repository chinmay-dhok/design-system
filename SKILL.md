---
name: chinmay-dhok-design-system
description: >-
  Authoritative design system and styling guide for Chinmay Dhok's personal
  portfolio ecosystem. Covers web pages (Premium Glassmorphism), PDF artifacts
  (resumes, cover letters), GitHub profile README, Gemini Sparks pages, PWA
  config, JavaScript behaviors, and LinkedIn content. Activate whenever
  generating, modifying, or reviewing any portfolio artifact.
---

# Chinmay Dhok — Design System Skill

> **Purpose:** This skill is the **single source of truth** for all styling, design tokens, component patterns, JavaScript behaviors, and content guidelines used across the portfolio ecosystem. Any AI agent that consumes this skill MUST treat these rules as **non-negotiable constraints**.

## When to Activate

Activate this skill whenever the user asks to:

- Create or modify any page on `chinmay-dhok.github.io` (portfolio, cover letter, playbook, sparks)
- Create a new Gemini Spark page
- Build or restyle a Cloud, AI, cost, or telemetry dashboard (see [`references/usage-dashboard-architecture.md`](references/usage-dashboard-architecture.md) and [`examples/usage-dashboard-starter.css`](examples/usage-dashboard-starter.css))
- Generate a new PDF artifact (resume, cover letter, accomplishments document)
- Update the `chinmay-dhok` GitHub profile `README.md`
- Create LinkedIn posts or career-marketing content
- Add new projects, certifications, or sections to any portfolio surface
- Generate any HTML/CSS/JS that should match the portfolio aesthetic
- Modify PWA configuration, service worker, or manifest

---

## 1. Ecosystem Architecture

```
chinmay-dhok.github.io/                ← Portfolio Hub (Glassmorphism + Outfit)
├── index.html                         ← Main portfolio (Hero, About, Projects, Docs)
├── cover-letter.html                  ← Interactive web cover letter
├── strategic-playbook.html            ← Strategic Playbook landing
├── gemini-spark.html                  ← Gemini Spark library hub
├── sparks/                            ← Individual spark case-study pages
│   ├── gmail-organization.html
│   ├── delivery-tracking.html
│   ├── job-search.html
│   ├── daily-news.html
│   └── plant-care.html
├── playbook/                          ← Strategic Playbook (sub-repo)
│   └── index.html
├── Chinmay_Dhok_Resume_2026.pdf       ← Modern resume
├── Chinmay_Dhok_Cover_Letter.pdf      ← Formal cover letter
├── Chinmay_Dhok_Master_Accomplishments_Public.pdf
├── main_profile.jpg                   ← Primary profile photo
├── luffy_splash.jpg                   ← PWA splash screen image
├── og-image-hq.png                    ← Social media preview (1200×630)
├── manifest.json                      ← PWA manifest
├── service-worker.js                  ← App Shell + Network-First SW
├── _headers                           ← Cloudflare/GitHub Pages security headers
└── icons/                             ← PWA icons (192, 512, maskable)

github.com/chinmay-dhok/chinmay-dhok  ← Profile README (Markdown + shields.io)
└── README.md
```

### Surface Summary

| Surface | Aesthetic | Font | Theme |
|---|---|---|---|
| **Portfolio Hub** (`index.html`) | Premium Glassmorphism (M3) | Outfit | Dark default, Light supported |
| **Cover Letter Page** | Premium Glassmorphism (M3) | Outfit | Dark default |
| **Strategic Playbook** | Premium Glassmorphism (M3) | Outfit | Dark default |
| **Gemini Sparks** | Glassmorphism + Gemini Brand | Outfit | Dark default |
| **GitHub Profile** | GitHub Markdown + shields.io | N/A | N/A |
| **PDF Resume** | Print-Optimized 2-Column | Inter | White/Dark sidebar |
| **PDF Cover Letter** | Print-Optimized 2-Column | Inter | White/Dark sidebar |

---

## 2. Web Design System — "Premium Glassmorphism"

> **CRITICAL:** All web pages MUST use these tokens exactly. Do NOT deviate. For full token values, see [`references/web-design-tokens.md`](references/web-design-tokens.md).

### 2.1 Color Tokens (Material 3)

#### Dark Mode (Default — `:root`)

| Token | Value | Usage |
|---|---|---|
| `--md-sys-color-background` | `#0f1115` | Page background |
| `--md-sys-color-on-background` | `#e1e2e8` | Primary text, headings |
| `--md-sys-color-primary` | `#a8c7fa` | Links, accents, active states, focus outlines |
| `--md-sys-color-secondary` | `#c2c7cf` | Body text, descriptions, labels |
| `--md-sys-color-tertiary` | `#38bdf8` | Gradient endpoints, highlights |
| `--md-sys-color-surface` | `rgba(20, 22, 27, 0.6)` | Cards, scrolled navbar, footer |
| `--md-sys-color-surface-variant` | `rgba(68, 71, 78, 0.4)` | Badges, theme toggle, mobile menu btn |
| `--md-sys-color-outline` | `rgba(142, 145, 153, 0.2)` | Borders, dividers, badge outlines |

#### Light Mode (`[data-theme="light"]`)

| Token | Value |
|---|---|
| `--md-sys-color-background` | `#f8fafc` |
| `--md-sys-color-on-background` | `#0f172a` |
| `--md-sys-color-primary` | `#2563eb` |
| `--md-sys-color-secondary` | `#475569` |
| `--md-sys-color-tertiary` | `#0ea5e9` |
| `--md-sys-color-surface` | `rgba(255, 255, 255, 0.7)` |
| `--md-sys-color-surface-variant` | `rgba(241, 245, 249, 0.6)` |
| `--md-sys-color-outline` | `rgba(148, 163, 184, 0.3)` |

### 2.2 Typography

- **Primary Font:** `'Outfit', sans-serif` — **NEVER use system fonts**
- **Weights:** 300 (body light), 400 (body), 500 (nav, badges), 600 (card titles), 700 (headings), 800 (hero h1)
- **Icons:** `Material Symbols Rounded` (FILL=1, opsz=24, wght=400, GRAD=0)
- **Heading tracking:** `-1px` to `-2px`; body uses default

### 2.3 Glassmorphism

Every card, scrolled navbar, and footer MUST implement:
```css
background-color: var(--md-sys-color-surface);
backdrop-filter: blur(24px);
-webkit-backdrop-filter: blur(24px); /* REQUIRED for Safari */
```

### 2.4 Shape Tokens

| Token | Value | Usage |
|---|---|---|
| `--md-shape-corner-xl` | `28px` | Standard project cards |
| `--md-shape-corner-lg` | `20px` | Document cards, skill cards |
| `--md-shape-corner-md` | `16px` | Morphed card icons, mobile menu btn |
| `--md-shape-corner-sm` | `12px` | Small elements |
| `--md-shape-corner-full` | `100px` | Badges, pill buttons, nav CTA |

### 2.5 Motion System (M3 Expressive — Spring Physics)

> **Rule:** ALL animations use spring-physics cubic-bezier curves. **NEVER** use generic `ease`, `ease-in-out`, or `linear`.

| Token | Curve | Use For |
|---|---|---|
| `expressive-default-spatial` | `cubic-bezier(0.38, 1.21, 0.22, 1.00)` | Position/size transforms |
| `expressive-default-effects` | `cubic-bezier(0.34, 0.80, 0.34, 1.00)` | Opacity, color, blur |
| `duration-fast` | `150ms` | Hover color shifts |
| `duration-medium` | `350ms` | Card transitions, nav scroll |
| `duration-default` | `500ms` | Scroll reveals, page transitions |

**Mandatory interactive behaviors:**

| Interaction | CSS |
|---|---|
| Card hover | `transform: translateY(-8px) scale(1.02)` + `box-shadow: 0 24px 60px rgba(66, 133, 244, 0.15)` |
| Card press | `transform: scale(0.97)` with `duration-fast` |
| Card icon morph | `border-radius: 50%` → `16px` + color inversion on hover |
| Card ripple | `::after` radial-gradient follows `--ripple-x` / `--ripple-y` via JS |
| Nav link underline | Width expands from center on hover |
| Arrow nudge | `.btn-text .material-symbols-rounded` → `translateX(8px)` on card hover |
| Badge hover | `translateY(-2px)` + primary border |

### 2.6 Background Shapes (Ambient Orbs)

Three fixed blurred gradient orbs with 25s `float` animation:
- **Shape 1** (Blue): 600×600, top-left, `rgba(66, 133, 244, 0.25)`
- **Shape 2** (Purple): 700×700, bottom-right, `rgba(142, 117, 178, 0.2)`, 10s delay
- **Shape 3** (Magenta): 450×450, center-left, `rgba(233, 67, 122, 0.15)`, 5s delay
- All: `filter: blur(140px)`, `opacity: 0.6`, `position: fixed`, `z-index: -1`

### 2.7 Scroll Reveal System

- `.reveal` starts at `opacity: 0; translateY(40px)` → transitions to visible
- `.reveal-stagger` applies 80ms incremental delays to children (up to 6)
- Hero uses `.hero-stagger-{1-4}` with 100ms delays
- Uses `IntersectionObserver` with `threshold: 0.1`

### 2.8 Accessibility

- `@media (prefers-reduced-motion: reduce)` — disables ALL transitions and animations
- `:focus-visible` — 2px solid primary, 4px offset, 8px radius
- All interactive cards are `<a>` elements (keyboard-navigable)
- Semantic `<section>`, `<nav>`, `<footer>`, `<h1>`→`<h2>`→`<h3>` hierarchy
- Mobile nav: `aria-label` on all buttons, overlay closes with click/tap

### 2.9 Security Headers

All HTML pages MUST include:
```html
<meta http-equiv="Content-Security-Policy" content="default-src 'self'; style-src 'self' 'unsafe-inline' https://fonts.googleapis.com; font-src 'self' https://fonts.gstatic.com; img-src 'self' data: https:; script-src 'self' 'unsafe-inline';">
<meta name="referrer" content="no-referrer-when-downgrade">
```

---

## 3. Gemini Sparks Design System

Sparks pages share the base Glassmorphism system but add **Gemini brand tokens**:

```css
--gemini-blue: #4285F4;
--gemini-purple: #8E75B2;
--gemini-gradient: linear-gradient(135deg, #4285F4, #8E75B2, #E9437A);
```

**Key differences from base pages:**
- `--md-sys-color-surface` uses `0.7` opacity (slightly more opaque)
- Primary accent is `--gemini-blue` (`#4285F4`) instead of `--md-sys-color-primary`
- Focus ring uses `--gemini-blue` instead of primary
- Section headings use the 3-color Gemini gradient
- Spark cards use asymmetric radii: `xl xl sm xl`

For the full template structure, see [`references/component-patterns.md`](references/component-patterns.md).

---

## 4. JavaScript Behavior Patterns

All portfolio pages share these JavaScript modules. When creating new pages, **always include all of them**.

See [`references/javascript-behaviors.md`](references/javascript-behaviors.md) for complete code.

| Module | Purpose |
|---|---|
| **Theme Toggle** | Dark/Light switch with `localStorage` persistence + `meta[theme-color]` update |
| **Navbar Scroll** | Adds `.scrolled` class at `scrollY > 20` for glassmorphism effect |
| **Active Nav Indicator** | `IntersectionObserver` highlights current section's nav link |
| **Scroll Reveal** | `IntersectionObserver` with `threshold: 0.1`, `rootMargin: '0px 0px -50px 0px'` |
| **Card Ripple** | Tracks `mousemove` on `.card`, updates `--ripple-x` and `--ripple-y` |
| **Mobile Nav Drawer** | Toggle `.open` on nav links, `.active` on overlay, locks body scroll |
| **PWA Install** | Captures `beforeinstallprompt`, shows install button |
| **Service Worker** | Registers `service-worker.js` |

---

## 5. PWA Configuration

See [`references/pwa-config.md`](references/pwa-config.md) for complete config.

**Key values:**
- `name`: `"Chinmay Dhok — Portfolio"`
- `short_name`: `"C. Dhok"`
- `background_color` / `theme_color`: `#0f1115`
- `display`: `standalone`
- Icons: 192px, 512px, and maskable 512px
- Splash: `luffy_splash.jpg` with scale-in animation
- Service Worker: App Shell (pre-cache core pages) + Network-First for HTML + Cache-First for assets

---

## 6. PDF Artifact Design System

See [`references/pdf-artifact-guide.md`](references/pdf-artifact-guide.md) for complete rules.

| Property | Value |
|---|---|
| **Font** | `'Inter', sans-serif` |
| **Page** | `@page { size: letter; margin: 0 }` |
| **Layout** | Sidebar (3in, `#1A2E35`) + Main (5.5in, `#FFFFFF`) |
| **Body** | `width: 8.5in; height: 10.5in` — strictly enforced single page |
| **Accent** | `#2563EB` |
| **Body text** | `#334155` |
| **Icons** | Font Awesome 6.4 |
| **Print CSS** | `@media print { overflow: hidden !important }` — prevents spill |

---

## 7. GitHub Profile README

See [`references/github-profile-guide.md`](references/github-profile-guide.md) for full conventions.

**Critical rules:**
1. **NEVER remove** the `capsule-render` waving header (`customColorList=2563eb,0ea5e9,38bdf8`)
2. `shields.io` badge scheme: `#2563eb` (primary), `#0ea5e9` (cyan), `#EA4335` (red), `#252525` (dark)
3. Technical Arsenal = 3-column `<table>` (Cloud, Security, AI)
4. Featured Projects = markdown table with emoji prefixes (🛡️🎯🔍🔗🤖)
5. Certifications in `<details>` collapsible
6. Stats: `github-readme-stats` + `streak-stats` with `theme=transparent`, `hide_border=true`

---

## 8. Content Voice & Tone

| Dimension | Rule |
|---|---|
| **Tagline** | *"Bridging the gap between high-velocity engineering and rigorous enterprise compliance."* |
| **Tone** | Confident, technical, concise. No buzzword fluff. |
| **Themes** | Zero-Trust, AI-Assisted Security, IaC, Compliance Automation |
| **Metrics** | Always use specifics: "524+ repos", "SOC 2 Type II clean reports", "1500+ users" |
| **LinkedIn emojis** | Sparingly: 🛡️ 🚀 🔐 ☁️ 🤖 |
| **LinkedIn structure** | Hook → Problem → Solution → Quantified Result → CTA |

---

## 9. File & Asset Naming Conventions

| Asset | Convention |
|---|---|
| Profile photo | `main_profile.jpg` — circular crop, `border: 2px solid primary` |
| Favicon | `main_profile.jpg` as `<link rel="icon">` |
| PWA icons | `icons/icon-{192,512}.png`, `icons/icon-maskable-512.png` |
| OG image | `og-image-hq.png` (1200×630 minimum) |
| PDFs | `Chinmay_Dhok_{Type}_{Year}.pdf` |
| HTML pages | Lowercase, hyphenated: `cover-letter.html`, `daily-news.html` |
| Spark pages | `sparks/{topic-slug}.html` |

---

## 10. Reference Files

| File | Contents |
|---|---|
| [`references/web-design-tokens.md`](references/web-design-tokens.md) | Complete CSS variable reference with copy-paste blocks |
| [`references/pdf-artifact-guide.md`](references/pdf-artifact-guide.md) | PDF/print layout, typography, and color rules |
| [`references/github-profile-guide.md`](references/github-profile-guide.md) | Profile README structure and update procedures |
| [`references/component-patterns.md`](references/component-patterns.md) | Copy-paste HTML for cards, badges, navbar, footer, hero, spark cards |
| [`references/javascript-behaviors.md`](references/javascript-behaviors.md) | Theme toggle, scroll reveal, ripple, mobile nav, PWA install JS |
| [`references/pwa-config.md`](references/pwa-config.md) | manifest.json, service-worker.js, _headers, and splash screen |
| [`references/linkedin-templates.md`](references/linkedin-templates.md) | Post structures and content templates |
| [`references/gemini-sparks-architecture.md`](references/gemini-sparks-architecture.md) | Gemini Sparks Drive integration, GCP automation, and Phase 1/Phase 2 blueprints |
| [`examples/base-web-styles.css`](examples/base-web-styles.css) | Reusable CSS containing all web tokens and components |
| [`examples/base-pdf-styles.css`](examples/base-pdf-styles.css) | Reusable CSS for PDF/print generation |
