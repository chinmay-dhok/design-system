## 2024-03-01 - [Mobile Navigation Drawer ARIA States]
**Learning:** Screen readers cannot infer the state (open/closed) of a slide-in navigation drawer purely from CSS classes (`.open` or `.active`). The mobile menu button must explicitly communicate this state change.
**Action:** Added `aria-expanded` and `aria-controls` to the mobile menu button template, and updated the JavaScript toggle functions to dynamically flip `aria-expanded` between `'true'` and `'false'` to ensure proper keyboard/screen-reader navigation sync.
