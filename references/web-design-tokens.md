# Web Design Tokens — Full Reference

This document contains the complete set of CSS custom properties (design tokens) used across all web pages in the Chinmay Dhok portfolio ecosystem.

Copy these into any new HTML page's `<style>` block to ensure visual consistency.

---

## Color Tokens

### Dark Mode (`:root` / `[data-theme="dark"]`)

```css
:root {
    /* Material 3 Dark Colors */
    --md-sys-color-background: #0f1115;
    --md-sys-color-on-background: #e1e2e8;
    --md-sys-color-primary: #a8c7fa;
    --md-sys-color-secondary: #c2c7cf;
    --md-sys-color-tertiary: #38bdf8;
    --md-sys-color-surface: rgba(20, 22, 27, 0.6);
    --md-sys-color-surface-variant: rgba(68, 71, 78, 0.4);
    --md-sys-color-outline: rgba(142, 145, 153, 0.2);
    --glass-blur: blur(24px);
}
```

### Light Mode (`[data-theme="light"]`)

```css
[data-theme="light"] {
    --md-sys-color-background: #f8fafc;
    --md-sys-color-on-background: #0f172a;
    --md-sys-color-primary: #2563eb;
    --md-sys-color-secondary: #475569;
    --md-sys-color-tertiary: #0ea5e9;
    --md-sys-color-surface: rgba(255, 255, 255, 0.7);
    --md-sys-color-surface-variant: rgba(241, 245, 249, 0.6);
    --md-sys-color-outline: rgba(148, 163, 184, 0.3);
}
```

---

## Motion Tokens (M3 Expressive Spring Physics)

```css
:root {
    /* Spatial curves (position, size, shape changes) */
    --md-motion-expressive-fast-spatial: cubic-bezier(0.42, 1.67, 0.21, 0.90);
    --md-motion-expressive-default-spatial: cubic-bezier(0.38, 1.21, 0.22, 1.00);
    --md-motion-expressive-slow-spatial: cubic-bezier(0.39, 1.29, 0.35, 0.98);
    --md-motion-standard-fast-spatial: cubic-bezier(0.27, 1.06, 0.18, 1.00);

    /* Effects curves (opacity, color, blur changes) */
    --md-motion-expressive-fast-effects: cubic-bezier(0.31, 0.94, 0.34, 1.00);
    --md-motion-expressive-default-effects: cubic-bezier(0.34, 0.80, 0.34, 1.00);
    --md-motion-expressive-slow-effects: cubic-bezier(0.34, 0.88, 0.34, 1.00);

    /* Duration tokens */
    --md-motion-duration-fast: 150ms;
    --md-motion-duration-medium: 350ms;
    --md-motion-duration-default: 500ms;
    --md-motion-duration-slow: 650ms;
}
```

### When to Use Which Curve

| Change Type | Use Curve | Use Duration |
|---|---|---|
| Hover color shift | `expressive-fast-effects` | `duration-fast` (150ms) |
| Card position/size | `expressive-default-spatial` | `duration-default` (500ms) |
| Navbar scroll glass effect | `expressive-default-effects` | `duration-medium` (350ms) |
| Scroll reveal entrance | `expressive-default-effects` (opacity) + `expressive-default-spatial` (transform) | `duration-default` (500ms) |
| Nav link underline expand | `expressive-default-spatial` | `duration-medium` (350ms) |

---

## Shape Tokens (Border Radius)

```css
:root {
    --md-shape-corner-xl: 28px;    /* Standard cards */
    --md-shape-corner-lg: 20px;    /* Document cards, skill cards */
    --md-shape-corner-md: 16px;    /* Morphed card icons, mobile menu btn */
    --md-shape-corner-sm: 12px;    /* Small elements */
    --md-shape-corner-full: 100px; /* Badges, pills, nav CTA */
}
```

---

## Spacing Tokens (8dp Scale)

```css
:root {
    --md-spacing-xs: 4px;
    --md-spacing-sm: 8px;
    --md-spacing-md: 16px;
    --md-spacing-lg: 24px;
    --md-spacing-xl: 32px;
    --md-spacing-2xl: 48px;
    --md-spacing-3xl: 64px;
}
```

---

## Typography

### Font Loading

```html
<link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded:opsz,wght,FILL,GRAD@24,400,1,0" rel="stylesheet" />
```

### Weight Scale

| Weight | Usage |
|---|---|
| 300 | Body paragraphs, taglines, card descriptions |
| 400 | Default body text |
| 500 | Nav items, badges, footer links |
| 600 | Card titles, button labels, section subtitles |
| 700 | Section titles, headings, hero h2 |
| 800 | Hero h1 only |

### Heading Sizes

| Element | Size | Weight | Letter-Spacing |
|---|---|---|---|
| Hero `h1` | `4.5rem` → `2.5rem` (mobile) | 800 | `-2px` |
| Section title | `2.8rem` → `2rem` (mobile) | 700 | `-1px` |
| Card `h2` | `1.3rem` | 600 | default |
| Card `h3` (skill) | `1.2rem` | inherit | default |

---

## Background Shapes

Three fixed ambient gradient orbs:

```css
.bg-shape {
    position: fixed;
    border-radius: 50%;
    filter: blur(140px);
    z-index: -1;
    opacity: 0.6;
    animation: float 25s infinite ease-in-out alternate;
}

.shape-1 { /* Blue */    width: 600px; height: 600px; background: rgba(66, 133, 244, 0.25); top: -150px; left: -150px; }
.shape-2 { /* Purple */  width: 700px; height: 700px; background: rgba(142, 117, 178, 0.2);  bottom: -100px; right: -200px; animation-delay: -10s; }
.shape-3 { /* Magenta */ width: 450px; height: 450px; background: rgba(233, 67, 122, 0.15);  top: 30%; left: 20%; animation-delay: -5s; }

/* Light mode overrides */
[data-theme="light"] .shape-1 { background: rgba(37, 99, 235, 0.15); }
[data-theme="light"] .shape-2 { background: rgba(14, 165, 233, 0.12); }
[data-theme="light"] .shape-3 { background: rgba(37, 99, 235, 0.08); }

@keyframes float {
    0%   { transform: translate(0, 0) scale(1); }
    50%  { transform: translate(60px, -40px) scale(1.15); }
    100% { transform: translate(-30px, 80px) scale(0.95); }
}
```

### HTML Structure (place immediately after `<body>`)

```html
<div class="bg-shape shape-1"></div>
<div class="bg-shape shape-2"></div>
<div class="bg-shape shape-3"></div>
```

---

## Gradient Patterns

### Section Title Shimmer
```css
.section-title {
    background: linear-gradient(90deg, var(--md-sys-color-primary), var(--md-sys-color-tertiary));
    background-size: 200% 100%;
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    animation: shimmer 6s ease-in-out infinite;
}

@keyframes shimmer {
    0%, 100% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
}
```

### Nav CTA Button Gradient
```css
.nav-btn {
    background: linear-gradient(90deg, var(--md-sys-color-primary), var(--md-sys-color-tertiary));
    color: #0f1115 !important;
}
```

---

## Responsive Breakpoints

| Breakpoint | Changes |
|---|---|
| `max-width: 1000px` | About layout → 1 column; Footer → 1 column |
| `max-width: 768px` | Hero h1 → 2.5rem; Grid → 1 column; Mobile nav drawer activates |
