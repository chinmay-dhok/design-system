# PDF Artifact Guide

Rules for generating HTML-to-PDF artifacts (resumes, cover letters, accomplishments documents) that are rendered via browser print → "Save as PDF".

---

## Page Setup

```css
@page {
    size: letter;   /* 8.5in × 11in */
    margin: 0;      /* Full bleed — padding is handled inside the layout */
}
```

**Body dimensions** are strictly enforced to prevent a second page:
```css
body {
    font-family: 'Inter', sans-serif;
    width: 8.5in;
    height: 10.5in;   /* NOT 11in — leaves margin for browser chrome */
    display: flex;
    margin: 0 auto;
    overflow: hidden;
}
```

---

## Layout: 2-Column Split

```
┌──────────────┬────────────────────────┐
│   SIDEBAR    │     MAIN CONTENT       │
│   (3in)      │     (5.5in)            │
│              │                        │
│  #1A2E35 bg  │  #FFFFFF bg            │
│  #E2E8F0 txt │  #334155 txt           │
│              │                        │
│  Photo       │  Date                  │
│  Name        │  Greeting / Body       │
│  Title       │  Achievements          │
│  Contact     │  Sign-off              │
│              │                        │
└──────────────┴────────────────────────┘
```

### Sidebar (`3in` width)

```css
.sidebar {
    width: 3in;
    background-color: #1A2E35;
    color: #fff;
    height: 100%;
    padding: 3rem 2rem;
    display: flex;
    flex-direction: column;
    overflow: hidden;
}
```

**Elements:**
1. **Profile photo** — 150×150px, `border-radius: 50%`, `border: 4px solid rgba(255,255,255,0.2)`
2. **Name** — `font-size: 3rem`, weight 700, centered
3. **Job title** — `font-size: 1.1rem`, weight 400, `letter-spacing: 1px`, `#E2E8F0`
4. **Divider** — `height: 1px`, `background: rgba(255,255,255,0.2)`
5. **Contact items** — Font Awesome icons (`fa-solid`, `fa-brands`) + text, `font-size: 0.95rem`

### Main Content (`5.5in` width)

```css
.main-content {
    width: 5.5in;
    padding: 2.5rem;
    background: #FFFFFF;
    display: flex;
    flex-direction: column;
    overflow: hidden;
    height: 100%;
}
```

---

## Color Palette

| Token | Value | Usage |
|---|---|---|
| `--sidebar-bg` | `#1A2E35` | Sidebar background |
| `--sidebar-text` | `#E2E8F0` | Sidebar body text |
| `--accent` | `#2563EB` | Headings, links, highlighted keywords |
| `--main-text` | `#334155` | Main content body text |
| `--main-bg` | `#FFFFFF` | Main content background |

---

## Typography

### Font Loading
```html
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
```

### Icon Loading
```html
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
```

### Text Styles

| Element | Size | Weight | Color |
|---|---|---|---|
| Name (sidebar) | `3rem` | 700 | `#FFFFFF` |
| Job title (sidebar) | `1.1rem` | 400 | `#E2E8F0` |
| Contact items | `0.95rem` | 400 | `#E2E8F0` |
| Date | `1rem` | 600 | `#334155` |
| Greeting | `1.4rem` | 700 | `#2563EB` |
| Body paragraphs | `1rem` | 400 | `#334155` |
| Achievement title | `1.05rem` | 700 | `#2563EB` |
| Sign-off | `1rem` | 600 | `#334155` |
| Signature | `1.4rem` | 700 | `#334155` |

---

## Print Media Rules

```css
@media print {
    html, body {
        height: 10.5in !important;
        max-height: 10.5in !important;
        overflow: hidden !important;
        margin: 0 !important;
        padding: 0 !important;
    }
    .sidebar, .main-content {
        height: 100% !important;
        overflow: hidden !important;
    }
}
```

**Critical:** The `overflow: hidden` on the body and both columns is what prevents content from spilling onto a second page. If content is too long, it must be **trimmed** rather than allowed to overflow.

---

## Content Guidelines for Cover Letters

1. **Date** — Auto-injected via JavaScript (`new Date().toLocaleDateString(...)`)
2. **Greeting** — Use "Dear Hiring Team," unless a specific name is known
3. **Body** — 2–3 short paragraphs max, then achievement groups
4. **Achievement groups** — Bold title with icon + bulleted list of 2–3 quantified results
5. **Highlighted keywords** — Use `<span class="highlight">` for key metrics (wraps in `#2563EB`, `font-weight: 600`)
6. **Body text** — `text-align: justify` for professional appearance
7. **Sign-off** — "Best regards," followed by signature name

---

## PDF File Naming

```
Chinmay_Dhok_{Type}_{Year}.pdf
```

Examples:
- `Chinmay_Dhok_Resume_2026.pdf`
- `Chinmay_Dhok_Cover_Letter.pdf`
- `Chinmay_Dhok_Master_Accomplishments_Public.pdf`
