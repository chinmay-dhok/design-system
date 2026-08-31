# GitHub Profile README Guide

Rules for maintaining the `chinmay-dhok/chinmay-dhok` repository's `README.md`.

---

## Structure (Top to Bottom)

1. **Dynamic Header Banner** — `capsule-render` waving gradient
2. **Contact Badges** — shields.io badge row
3. **Tagline** — Italicized mission statement
4. **Interactive Ecosystem CTA** — Large badges linking to portfolio and playbook
5. **Executive Summary** — Short professional bio with blockquote
6. **Technical Arsenal** — 3-column `<table>` with shield badges
7. **Featured Projects** — Markdown table with emoji prefixes
8. **Core Achievements** — Bullet list with quantified metrics
9. **Certifications** — Inside `<details>` collapsible
10. **GitHub Stats** — `github-readme-stats` + `github-readme-streak-stats`

---

## Critical Rules

### 1. Header Banner (NEVER REMOVE)

```html
<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&customColorList=2563eb,0ea5e9,38bdf8&height=200&section=header&text=Chinmay%20Dhok&fontSize=70&fontAlignY=35&desc=Senior%20Information%20Security%20Analyst%20%7C%20Cloud%20Architect&descAlignY=55&descSize=20" width="100%" />
</div>
```

**Color scheme:** `2563eb,0ea5e9,38bdf8` (matches portfolio primary/tertiary gradient)

### 2. Badge Color Scheme

All `shields.io` badges use this palette:

| Color | Hex | Usage |
|---|---|---|
| Primary Blue | `2563eb` | Portfolio, playbook CTAs |
| Cyan | `0ea5e9` | Playbook, secondary CTAs |
| Red | `EA4335` | Portfolio highlight badge |
| Dark | `252525` | GitHub badge |
| Azure Blue | `0078D4` | Azure badges |
| GCP Blue | `4285F4` | Google Cloud badges |
| AWS Dark | `232F3E` | AWS badges |
| Purple | `8E75B2` | Gemini AI badges |

**Badge style:** Always `style=for-the-badge` for CTAs, `style=flat-square` for tech stack badges.

### 3. Technical Arsenal Table

Must remain a centered 3-column `<table>` with `width="100%"`:

```markdown
| Column | Title | Contents |
|---|---|---|
| 1 (33%) | ☁️ Cloud & Infrastructure | GCP, Azure, AWS, Terraform |
| 2 (33%) | 🔐 Security & DevSecOps | Zero Trust, GitHub Actions, Tailscale, BurpSuite |
| 3 (33%) | 🤖 AI & Automation | Python, Gemini API, Bash, Docker |
```

When adding a new technology, add a new `<img>` badge inside the appropriate column's `<td>`.

### 4. Featured Projects Table

```markdown
| 🏆 Featured Project | 💡 Description | 🛠️ Tech Stack |
|---|---|---|
| {emoji} [**{Title}**]({url}) | {1-line description} | `Tech1` `Tech2` `Tech3` |
```

**Emoji conventions:**
- 🛡️ = Security/architecture project
- 🎯 = Offensive security/VAPT
- 🔍 = Compliance/auditing
- 🔗 = Supply chain/dependency
- 🤖 = AI/automation

### 5. Certifications Collapsible

```html
<details>
<summary><b>View Microsoft Certifications (Click to Expand)</b></summary>
<br>

- **Microsoft Certified: {Name}** ({Code})
...
</details>
```

### 6. Stats Widgets

```html
<div align="center">
  <img src="https://github-readme-stats.vercel.app/api?username=chinmay-dhok&show_icons=true&theme=transparent&hide_border=true&title_color=2563eb&icon_color=2563eb&text_color=1a1a2e" height="150" />
  <img src="https://github-readme-streak-stats.herokuapp.com/?user=chinmay-dhok&theme=transparent&hide_border=true&ring=2563eb&fire=EA4335&currStreakLabel=2563eb" height="150" />
</div>
```

---

## Adding a New Certification

1. Add it to the `<details>` list under Certifications
2. If it's a non-Microsoft cert, create a new subsection (e.g., `### 📜 Google Credentials`)

## Adding a New Project

1. Add a row to the Featured Projects table
2. Choose the appropriate emoji prefix
3. Ensure the repo exists and is public on GitHub
4. Update the tech stack with inline code blocks

## Updating the Executive Summary

Keep it under 3 sentences. Always include:
- Years of experience (update annually)
- Key domains: "Enterprise Information Security, Zero-Trust Architecture, and AI-Assisted DevSecOps"
- Core value proposition blockquote
