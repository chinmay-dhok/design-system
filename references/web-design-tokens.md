# Web Design Tokens (v2.0 — Material 3 & 4-Pillar Security Console)

## 1. Typography
- **Display & Headings:** `'Google Sans Flex', 'Google Sans', 'Roboto', system-ui, sans-serif`
- **Body & UI Controls:** `'Google Sans', 'Roboto', system-ui, sans-serif`
- **Telemetry, Metrics & Terminal Blueprints:** `'Roboto Mono', ui-monospace, monospace`

## 2. Core Surface & 4-Pillar Semantic Tokens

| Token | Dark (`[data-theme="dark"]`) | Light (`[data-theme="light"]`) | Purpose |
| :--- | :--- | :--- | :--- |
| `--bg` | `#131314` | `#f8fafc` | Primary canvas background |
| `--surface` | `rgba(24, 26, 32, 0.78)` | `rgba(255, 255, 255, 0.88)` | Elevated glass/M3 card surface |
| `--c-cloud` | `#60a5fa` / `#8ab4f8` | `#1d4ed8` | Pillar 1 — Cloud Security |
| `--c-app` | `#f472b6` / `#f28b82` | `#be185d` | Pillar 2 — Application Security (AppSec/VAPT) |
| `--c-code` | `#34d399` / `#81c995` | `#047857` | Pillar 3 — Code & Supply Chain Security |
| `--c-grc` | `#fbbf24` / `#fdd663` | `#b45309` | Pillar 4 — GRC, Privacy & Compliance |
| `--c-ai` | `#a78bfa` / `#c58af9` | `#6d28d9` | Force Multiplier — AI SecOps & Builders |

## 3. Layout & Overflow Guarantees
- Zero horizontal scroll at `390×844` mobile and `1440×900` desktop (`overflow-x: clip` on backdrop layer & drawer portal).
- Floating widgets (`SecBot`) must respect bottom-right safe docking or auto-offset near `footer` so the footer QR code and `Privacy · Security` links are never obscured.
