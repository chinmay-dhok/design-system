# PWA Configuration Guide

Complete reference for the Progressive Web App setup used on `chinmay-dhok.github.io`.

---

## manifest.json

```json
{
    "name": "Chinmay Dhok — Portfolio",
    "short_name": "C. Dhok",
    "description": "Senior Information Security Analyst & Cloud Architect. Interactive career portfolio.",
    "start_url": "/",
    "display": "standalone",
    "background_color": "#0f1115",
    "theme_color": "#0f1115",
    "orientation": "any",
    "scope": "/",
    "icons": [
        { "src": "icons/icon-192.png",          "sizes": "192x192", "type": "image/png", "purpose": "any" },
        { "src": "icons/icon-512.png",          "sizes": "512x512", "type": "image/png", "purpose": "any" },
        { "src": "icons/icon-maskable-512.png", "sizes": "512x512", "type": "image/png", "purpose": "maskable" }
    ],
    "screenshots": [
        { "src": "icons/screenshot-wide.png",   "sizes": "1280x720", "type": "image/png", "form_factor": "wide",   "label": "Portfolio homepage in dark mode" },
        { "src": "icons/screenshot-mobile.png", "sizes": "390x844",  "type": "image/png", "form_factor": "narrow", "label": "Portfolio on mobile" }
    ],
    "categories": ["portfolio", "business"],
    "lang": "en",
    "dir": "ltr"
}
```

---

## Service Worker Strategy

The service worker uses a **hybrid** caching strategy:

| Request Type | Strategy | Rationale |
|---|---|---|
| **HTML pages** | Network-First → Cache fallback | Always serve fresh content when online |
| **PDFs** | Network-First → Cache fallback | Resumes may be updated frequently |
| **Assets** (images, fonts, CSS, JS) | Cache-First → Network fallback | Immutable assets, fast load |
| **Cross-origin** | Skip entirely | Don't cache third-party resources |

### App Shell (Pre-cached on Install)

```javascript
const APP_SHELL = [
    '/',
    '/index.html',
    '/main_profile.jpg',
    '/manifest.json',
    '/icons/icon-192.png',
    '/icons/icon-512.png',
    '/gemini-spark.html',
    '/strategic-playbook.html'
];
```

### Cache Naming

Format: `chinmay-portfolio-v{N}` — increment the version number on each deployment to trigger old cache cleanup.

### Offline Fallback

- HTML: Falls back to cached version, then `/index.html`
- Images: Returns an SVG placeholder with `#a8c7fa` text on `#14161b` background

---

## Splash Screen

Shown **only** when launched as an installed PWA app (not on regular web visits).

### CSS

```css
#pwa-splash {
    display: none;
    position: fixed;
    inset: 0;
    background-color: var(--md-sys-color-background);
    z-index: 99999;
    justify-content: center;
    align-items: center;
    transition: opacity 0.8s cubic-bezier(0.4, 0, 0.2, 1), visibility 0.8s;
}

@media (display-mode: standalone) {
    #pwa-splash { display: flex; }
}

.splash-img {
    max-width: 90vw;
    max-height: 80vh;
    border-radius: 12px;
    object-fit: contain;
    box-shadow: 0 10px 40px rgba(0, 0, 0, 0.4);
    opacity: 0;
    transform: scale(0.8) translateY(40px);
    animation: splash-in 1s cubic-bezier(0.34, 1.56, 0.64, 1) forwards;
}
```

### HTML

```html
<div id="pwa-splash">
    <div class="splash-content">
        <img src="luffy_splash.jpg" alt="Splash" class="splash-img">
    </div>
</div>
```

---

## Security Headers (`_headers` file)

For Cloudflare Pages or GitHub Pages custom headers:

```
/*
  X-Frame-Options: DENY
  X-Content-Type-Options: nosniff
  Referrer-Policy: no-referrer-when-downgrade
  Permissions-Policy: camera=(), microphone=(), geolocation=()
  Content-Security-Policy: default-src 'self'; style-src 'self' 'unsafe-inline' https://fonts.googleapis.com; font-src 'self' https://fonts.gstatic.com; img-src 'self' data: https:; script-src 'self' 'unsafe-inline';
  Strict-Transport-Security: max-age=31536000; includeSubDomains; preload
```

---

## Required HTML Head Tags

Every page must include these PWA-related tags:

```html
<link rel="icon" type="image/jpeg" href="main_profile.jpg">
<link rel="apple-touch-icon" href="icons/icon-192.png">
<meta name="theme-color" content="#0f1115" id="meta-theme-color">
<link rel="manifest" href="manifest.json">
```

For pages in subdirectories (e.g., `sparks/`, `playbook/`), adjust paths:
```html
<link rel="icon" type="image/jpeg" href="../main_profile.jpg">
<link rel="apple-touch-icon" href="../icons/icon-192.png">
<link rel="manifest" href="../manifest.json">
```
