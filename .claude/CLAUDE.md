# Chinmay Dhok — Design System (Claude Code Instructions)

> This file is auto-loaded by Claude Code. Read `SKILL.md` in the repo root for the **complete** design system.

## Ecosystem

This design system governs all artifacts in Chinmay Dhok's career portfolio:
- **Web pages** (`chinmay-dhok.github.io`) — Premium Glassmorphism (M3)
- **PDF artifacts** (resumes, cover letters) — Clean 2-column print layout
- **GitHub profile** (`chinmay-dhok/README.md`) — Badge-rich markdown
- **Gemini Sparks** (AI automation case studies) — Glassmorphism + Gemini Brand
- **LinkedIn posts** — Structured, metrics-driven content

## Quick Rules

### Web Pages
- **Font:** `Outfit` (Google Fonts). **NEVER** use system fonts.
- **Colors:** M3 tokens. Dark default: `#0f1115` bg, `#a8c7fa` primary, `#38bdf8` tertiary.
- **Glassmorphism:** `backdrop-filter: blur(24px)` on ALL surfaces. Always include `-webkit-` prefix.
- **Motion:** M3 Expressive spring-physics curves ONLY. Never `ease` or `ease-in-out`.
- **Card hover:** `translateY(-8px) scale(1.02)` + enhanced box-shadow.
- **Card icon morph:** Circle → Rounded square with color inversion.
- **Icons:** Material Symbols Rounded (filled, opsz=24).
- **Accessibility:** `prefers-reduced-motion`, `focus-visible`, semantic HTML.
- **Security:** Include CSP meta tag on every page.

### PDF Artifacts
- **Font:** `Inter` (Google Fonts). Icons: Font Awesome 6.4.
- **Layout:** Sidebar 3in (`#1A2E35`) + Main 5.5in (`#FFFFFF`).
- **Page:** `@page { size: letter; margin: 0 }`. Strictly single page (`overflow: hidden`).
- **Accent:** `#2563EB`. Body text: `#334155`.

### GitHub Profile
- **NEVER** remove the `capsule-render` header banner.
- Badge scheme: `#2563eb`, `#0ea5e9`, `#EA4335`, `#252525`.
- 3-column `<table>` for Technical Arsenal.
- Featured Projects in markdown table with emoji prefixes.
- Certifications in `<details>` collapsible.

### Content Voice
- Tagline: *"Bridging the gap between high-velocity engineering and rigorous enterprise compliance."*
- Tone: Confident, technical, concise. Quantified metrics over vague claims.

## Reference Files

Read these for implementation details:

| File | Contents |
|---|---|
| `references/web-design-tokens.md` | Full CSS variable reference |
| `references/pdf-artifact-guide.md` | PDF/print layout rules |
| `references/github-profile-guide.md` | Profile README conventions |
| `references/component-patterns.md` | Copy-paste HTML patterns |
| `references/javascript-behaviors.md` | Theme toggle, scroll reveal, ripple, PWA |
| `references/pwa-config.md` | manifest.json, service worker, security headers |
| `references/linkedin-templates.md` | Post structures and templates |
| `examples/base-web-styles.css` | Reusable web CSS |
| `examples/base-pdf-styles.css` | Reusable print CSS |
