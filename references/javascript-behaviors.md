# JavaScript Behavior Patterns

All portfolio web pages share these JavaScript modules. When creating a new page, **include every module** listed below.

---

## 1. Theme Toggle (Dark ↔ Light)

Persists user preference in `localStorage`. Also updates the `<meta name="theme-color">` for PWA address bar coloring.

```javascript
const toggleBtn = document.getElementById('theme-toggle');
const sunIcon = document.getElementById('sun-icon');
const moonIcon = document.getElementById('moon-icon');
const metaThemeColor = document.getElementById('meta-theme-color');

const savedTheme = localStorage.getItem('theme');
const defaultTheme = savedTheme === 'light' ? 'light' : 'dark';

document.documentElement.setAttribute('data-theme', defaultTheme);
document.body.setAttribute('data-theme', defaultTheme);
updateIcons(defaultTheme);
updateMetaTheme(defaultTheme);

toggleBtn.addEventListener('click', () => {
    const currentTheme = document.body.getAttribute('data-theme');
    const newTheme = currentTheme === 'dark' ? 'light' : 'dark';

    document.documentElement.setAttribute('data-theme', newTheme);
    document.body.setAttribute('data-theme', newTheme);
    localStorage.setItem('theme', newTheme);
    updateIcons(newTheme);
    updateMetaTheme(newTheme);
});

function updateIcons(theme) {
    sunIcon.style.display = theme === 'dark' ? 'block' : 'none';
    moonIcon.style.display = theme === 'dark' ? 'none' : 'block';
}

function updateMetaTheme(theme) {
    metaThemeColor.setAttribute('content', theme === 'dark' ? '#0f1115' : '#f8fafc');
}
```

**Requirements:**
- `<body>` must have `data-theme="dark"` as default
- `<html>` and `<body>` both need `data-theme` set (for CSS selectors)
- Theme toggle button SVGs: Sun icon (shown in dark mode), Moon icon (shown in light mode)

---

## 2. Navbar Scroll Glassmorphism

Adds `.scrolled` class to navbar when user scrolls past 20px, activating glassmorphism background.

```javascript
const navbar = document.querySelector('.navbar');
window.addEventListener('scroll', () => {
    navbar.classList.toggle('scrolled', window.scrollY > 20);
});
```

---

## 3. Active Nav Indicator

Uses `IntersectionObserver` to highlight the current section's nav link with an underline.

```javascript
const sections = document.querySelectorAll('section[id]');
const navItems = document.querySelectorAll('.nav-links a.nav-item');

const navObserver = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            navItems.forEach(item => item.classList.remove('active'));
            const activeLink = document.querySelector(`.nav-links a[href="#${entry.target.id}"]`);
            if (activeLink) activeLink.classList.add('active');
        }
    });
}, { threshold: 0.3, rootMargin: '-100px 0px -50% 0px' });

sections.forEach(section => navObserver.observe(section));
```

---

## 4. Scroll Reveal

Reveals `.reveal` elements as they enter the viewport. Uses `unobserve` to fire only once per element.

```javascript
const revealObserver = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.classList.add('visible');
            revealObserver.unobserve(entry.target);
        }
    });
}, { threshold: 0.1, rootMargin: '0px 0px -50px 0px' });

document.querySelectorAll('.reveal').forEach(el => revealObserver.observe(el));
```

---

## 5. Card Ripple Effect

Tracks mouse position over `.card` elements and sets CSS custom properties for the radial gradient ripple.

```javascript
document.querySelectorAll('.card').forEach(card => {
    let rafId = null;
    let cachedX = 0;
    let cachedY = 0;

    card.addEventListener('mousemove', (e) => {
        // Cache coordinates to avoid accessing stale event object later
        // Update them on every event, so the tail events aren't dropped
        cachedX = e.clientX;
        cachedY = e.clientY;

        if (rafId) return; // Prevent layout trashing by throttling

        rafId = requestAnimationFrame(() => {
            const rect = card.getBoundingClientRect();
            const x = ((cachedX - rect.left) / rect.width) * 100;
            const y = ((cachedY - rect.top) / rect.height) * 100;
            card.style.setProperty('--ripple-x', x + '%');
            card.style.setProperty('--ripple-y', y + '%');
            rafId = null;
        });
    });
});
```

**CSS counterpart** (in `.card::after`):
```css
background: radial-gradient(circle at var(--ripple-x, 50%) var(--ripple-y, 50%),
            rgba(168, 199, 250, 0.12) 0%, transparent 70%);
```

---

## 6. Mobile Navigation Drawer

Opens/closes a slide-in nav drawer from the right, with a semi-transparent overlay that locks body scroll.

```javascript
const mobileMenuBtn = document.getElementById('mobile-menu-btn');
const navLinksEl = document.getElementById('nav-links');
const navOverlay = document.getElementById('nav-overlay');

function openMobileNav() {
    navLinksEl.classList.add('open');
    navOverlay.classList.add('active');
    document.body.style.overflow = 'hidden';
}

function closeMobileNav() {
    navLinksEl.classList.remove('open');
    navOverlay.classList.remove('active');
    document.body.style.overflow = '';
}

mobileMenuBtn.addEventListener('click', () => {
    navLinksEl.classList.contains('open') ? closeMobileNav() : openMobileNav();
});

navOverlay.addEventListener('click', closeMobileNav);

// Close on link click
navLinksEl.querySelectorAll('a').forEach(link => {
    link.addEventListener('click', closeMobileNav);
});
```

---

## 7. PWA Install Prompt

Captures the browser's `beforeinstallprompt` event, shows an install button, and triggers the native install dialog.

```javascript
let deferredPrompt;
const installBtn = document.getElementById('install-btn');

window.addEventListener('beforeinstallprompt', (e) => {
    e.preventDefault();
    deferredPrompt = e;
    installBtn.classList.add('show');
});

installBtn.addEventListener('click', async () => {
    if (deferredPrompt) {
        deferredPrompt.prompt();
        const { outcome } = await deferredPrompt.userChoice;
        console.log(`Install outcome: ${outcome}`);
        deferredPrompt = null;
        installBtn.classList.remove('show');
    }
});

window.addEventListener('appinstalled', () => {
    installBtn.classList.remove('show');
    deferredPrompt = null;
});
```

---

## 8. Service Worker Registration

```javascript
if ('serviceWorker' in navigator) {
    navigator.serviceWorker.register('service-worker.js')
        .then(reg => console.log('SW registered:', reg.scope))
        .catch(err => console.error('SW registration failed:', err));
}
```

---

## 9. PWA Splash Screen

Shown only when launched as an installed app (`display-mode: standalone`). Removed immediately on regular web visits.

```javascript
window.addEventListener('load', () => {
    const splash = document.getElementById('pwa-splash');
    if (splash) {
        const isStandalone = window.matchMedia('(display-mode: standalone)').matches
                          || window.navigator.standalone;
        if (!isStandalone) {
            splash.remove();
        } else {
            setTimeout(() => {
                splash.classList.add('hidden');
                setTimeout(() => splash.remove(), 800);
            }, 2500);
        }
    }
});
```

---

## 10. Cover Letter Date Injection

Used in cover letter pages to auto-fill the current date.

```javascript
const dateEl = document.querySelector('.date');
if (dateEl) {
    dateEl.textContent = new Date().toLocaleDateString('en-US', {
        year: 'numeric', month: 'long', day: 'numeric'
    });
}
```
