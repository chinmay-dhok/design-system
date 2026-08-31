# 🎨 Chinmay Dhok — Design System

<div align="center">
  <br>
  <strong>A portable, AI-consumable design system for maintaining visual and structural consistency across my career portfolio ecosystem.</strong>
  <br><br>
  <img src="https://img.shields.io/badge/Antigravity-SKILL.md-2563eb?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Claude_Code-.claude/CLAUDE.md-8E75B2?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Cursor-.cursorrules-38bdf8?style=for-the-badge" />
  <br><br>
</div>

---

## What Is This?

This repository is the **single source of truth** for every styling decision, design token, component pattern, JavaScript behavior, and content guideline used across my portfolio:

- 🌐 **Web pages** → Premium Glassmorphism (Material 3 + Spring-physics motion)
- 📄 **PDF artifacts** → Clean 2-column print layout
- 🐙 **GitHub profile** → Badge-rich structured markdown
- 💼 **LinkedIn posts** → Structured, metrics-driven templates

It's structured as an **AI agent skill** — clone it, point your agent at it, and it will generate artifacts that match my design language perfectly.

---

## Supported AI Tools

| Tool | Auto-Discovery File | Setup |
|---|---|---|
| **Google Antigravity** | `SKILL.md` | Clone into `~/.gemini/config/skills/design-system/` (global) or `.agents/skills/design-system/` (project) |
| **Claude Code** | `.claude/CLAUDE.md` | Clone into your workspace root |
| **Cursor** | `.cursorrules` | Clone into your workspace root |
| **Windsurf / Others** | `SKILL.md` | Point the agent to read `SKILL.md` |

---

## Repository Structure

```
design-system/
│
├── SKILL.md                              ← 🎯 Main AI skill file (START HERE)
├── README.md                             ← This file
├── .cursorrules                          ← Cursor auto-discovery
├── .claude/CLAUDE.md                     ← Claude Code auto-discovery
├── .gitignore
│
├── references/                           ← 📚 Deep-dive documentation
│   ├── web-design-tokens.md              ← Full CSS variable reference (colors, motion, shape, spacing)
│   ├── pdf-artifact-guide.md             ← PDF/print layout, typography, and color rules
│   ├── github-profile-guide.md           ← GitHub profile README structure and conventions
│   ├── component-patterns.md             ← Copy-paste HTML patterns (card, badge, navbar, footer, hero)
│   ├── javascript-behaviors.md           ← Theme toggle, scroll reveal, ripple, mobile nav, PWA
│   ├── pwa-config.md                     ← manifest.json, service worker, security headers, splash
│   ├── linkedin-templates.md             ← Post templates for projects, certs, audits, deep-dives
│   └── gemini-sparks-architecture.md     ← Gemini Sparks Drive integration, GCP automation, Phase 1/Phase 2
│
└── examples/                             ← 🧩 Reusable CSS files
    ├── base-web-styles.css               ← Tokens + components for web pages
    └── base-pdf-styles.css               ← Layout + tokens for print artifacts
```

---

## Quick Start

```bash
# Antigravity — Global skill (available in all projects)
git clone git@github.com:chinmay-dhok/design-system.git ~/.gemini/config/skills/design-system

# Antigravity — Project skill (checked into a specific workspace)
git clone git@github.com:chinmay-dhok/design-system.git .agents/skills/design-system

# Claude Code / Cursor / Windsurf
git clone git@github.com:chinmay-dhok/design-system.git design-system
```

---

## Design Philosophies

### 🌙 Web — "Premium Glassmorphism"

| Element | Specification |
|---|---|
| **Color system** | Material 3 tokens with Dark (default) + Light mode |
| **Surfaces** | Translucent with `backdrop-filter: blur(24px)` |
| **Typography** | `Outfit` from Google Fonts (300–800 weights) |
| **Motion** | M3 Expressive spring-physics curves — no generic `ease` |
| **Icons** | Material Symbols Rounded (filled variant) |
| **Background** | Three animated gradient orbs (`blur(140px)`) |
| **Interactions** | Card lift + ripple, icon morph, nav underline, scroll reveal |

### 📄 PDF — "Clean Print"

| Element | Specification |
|---|---|
| **Typography** | `Inter` from Google Fonts |
| **Layout** | 2-column: dark sidebar (3in) + white content (5.5in) |
| **Page** | US Letter, single page enforced (`overflow: hidden`) |
| **Icons** | Font Awesome 6.4 |

### 🐙 GitHub — "Badge-Rich Markdown"

| Element | Specification |
|---|---|
| **Header** | Dynamic `capsule-render` waving gradient |
| **Badges** | `shields.io` with portfolio color scheme |
| **Layout** | 3-column `<table>` for tech stack, markdown table for projects |
| **Stats** | `github-readme-stats` + streak stats, transparent theme |

---

## License

Private repository. All design decisions and content are proprietary to Chinmay Dhok.
