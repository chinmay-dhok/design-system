# Component Patterns

Copy-paste HTML patterns for the portfolio web pages. All components follow the Premium Glassmorphism design system.

---

## 1. Standard Card (Projects / Documents)

Used in the project grid and career docs grid.

```html
<a href="{URL}" class="card reveal" target="_blank" rel="noopener noreferrer">
    <div class="card-header">
        <div class="card-icon">
            <span class="material-symbols-rounded">{icon_name}</span>
        </div>
        <h2>{Card Title}</h2>
    </div>
    <p>{Card description — keep to 2 lines max.}</p>
    <span class="btn-text">
        {CTA text} <span class="material-symbols-rounded">arrow_forward</span>
    </span>
</a>
```

**CSS behaviors applied automatically:**
- Hover: `translateY(-8px) scale(1.02)` + blue box-shadow
- Press: `scale(0.97)`
- Icon morph: Circle → Rounded square with color inversion
- Ripple: Radial gradient follows mouse position
- Arrow: Slides 8px right on hover

**Common icon names:** `shield`, `description`, `work`, `code`, `security`, `cloud`, `bug_report`, `auto_awesome`, `verified`, `terminal`

---

## 2. Spark Card (Gemini Sparks)

A variant of the standard card with Google Blue accent.

```html
<a href="{URL}" class="card spark-card reveal" target="_blank" rel="noopener noreferrer">
    <div class="card-header">
        <div class="card-icon">
            <span class="material-symbols-rounded">{icon_name}</span>
        </div>
        <h2>{Spark Title}</h2>
    </div>
    <p>{Spark description.}</p>
    <span class="btn-text">
        Explore Spark <span class="material-symbols-rounded">arrow_forward</span>
    </span>
</a>
```

**Differences from standard card:**
- Background: `linear-gradient(145deg, rgba(66, 133, 244, 0.05) 0%, var(--md-sys-color-surface) 100%)`
- Icon color: `#4285F4` (Google Blue)
- Asymmetric corners: `xl xl sm xl`
- Hover shadow: `rgba(66, 133, 244, 0.25)`

---

## 3. Badge (Skills)

Used inside skill cards for technology badges.

```html
<span class="badge">
    <img src="https://cdn.simpleicons.org/{icon_slug}/white" alt="{Tech Name}" />
    {Tech Name}
</span>
```

Or without an icon:
```html
<span class="badge">{Tech Name}</span>
```

**CSS:** `border-radius: 100px` (pill), surface-variant background, outline border. Hover → primary border + `translateY(-2px)`.

---

## 4. Skill Card (About Section)

Groups related badges under a heading.

```html
<div class="skill-card reveal">
    <h3>{Category Name}</h3>
    <div class="skill-badges">
        <span class="badge">...</span>
        <span class="badge">...</span>
    </div>
</div>
```

---

## 5. Navbar

Sticky navbar with glassmorphism on scroll.

```html
<nav class="navbar" id="navbar">
    <div class="navbar-content">
        <a href="/" class="nav-brand">
            <img src="main_profile.jpg" alt="Chinmay Dhok" />
            Chinmay Dhok
        </a>
        <div class="nav-links" id="nav-links">
            <a href="#about" class="nav-item">About</a>
            <a href="#projects" class="nav-item">Projects</a>
            <a href="#career-docs" class="nav-item">Documents</a>
            <a href="playbook/" class="nav-btn">Strategic Playbook</a>
            <button id="theme-toggle" aria-label="Toggle theme">
                <!-- Sun/Moon SVG -->
            </button>
        </div>
        <button class="mobile-menu-btn" id="mobile-menu-btn" aria-label="Toggle menu" aria-expanded="false" aria-controls="nav-links">
            <span class="material-symbols-rounded">menu</span>
        </button>
    </div>
</nav>
<div class="nav-overlay" id="nav-overlay"></div>
```

**Scroll behavior:** On scroll > 50px, add `.scrolled` class → applies glassmorphism background, reduces padding, adds box-shadow.

---

## 6. Hero Section

```html
<section class="hero">
    <h1 class="reveal hero-stagger-1">Chinmay Dhok</h1>
    <h2 class="reveal hero-stagger-2">Senior Information Security Analyst</h2>
    <p class="hero-tagline reveal hero-stagger-3">
        "Bridging the gap between high-velocity engineering and rigorous enterprise compliance."
    </p>
    <div class="contact-links reveal hero-stagger-4">
        <a href="mailto:..." ><!-- SVG icon --> Email</a>
        <a href="https://linkedin.com/in/..." ><!-- SVG icon --> LinkedIn</a>
        <a href="https://github.com/..." ><!-- SVG icon --> GitHub</a>
    </div>
</section>
```

---

## 7. Section Layout

```html
<section id="{section-id}">
    <h2 class="section-title reveal">{Section Title}</h2>
    <div class="grid reveal-stagger">
        <!-- Cards go here -->
    </div>
</section>
```

**Section padding:** `var(--md-spacing-3xl) var(--md-spacing-xl)` = `64px 32px`
**Max width:** `1100px`, centered with `margin: 0 auto`

---

## 8. Footer (3-Column)

```html
<footer>
    <div class="footer-content">
        <div class="footer-brand">
            <h3>Chinmay Dhok</h3>
            <p>{Short bio}</p>
        </div>
        <div class="footer-links">
            <h4>QUICK LINKS</h4>
            <a href="...">{Link 1}</a>
            <a href="...">{Link 2}</a>
        </div>
        <div class="footer-social">
            <h4>CONNECT</h4>
            <div class="footer-social-links">
                <a href="..."><!-- SVG --> LinkedIn</a>
                <a href="..."><!-- SVG --> GitHub</a>
            </div>
        </div>
    </div>
    <div class="footer-bottom">
        <p class="copyright">&copy; {Year} Chinmay Dhok</p>
    </div>
</footer>
```

---

## 9. Contact Links (Pill Buttons)

```html
<a href="{URL}" class="contact-link" target="_blank">
    <!-- SVG icon -->
    {Label}
</a>
```

**CSS:** Surface-variant background, outline border, `border-radius: 100px`. Hover → primary tint background, primary border, `translateY(-2px)`.

---

## 10. Scroll Reveal

Add `class="reveal"` to any element for entrance animation. Wrap siblings in `class="reveal-stagger"` for 80ms staggered delays (up to 6 children).

```html
<div class="reveal-stagger">
    <div class="card reveal">...</div>   <!-- delay: 0ms -->
    <div class="card reveal">...</div>   <!-- delay: 80ms -->
    <div class="card reveal">...</div>   <!-- delay: 160ms -->
</div>
```

### JavaScript (Intersection Observer)

```javascript
const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.classList.add('visible');
        }
    });
}, { threshold: 0.1 });

document.querySelectorAll('.reveal').forEach(el => observer.observe(el));
```
