# Cloud, AI & Cost Telemetry Dashboard Architecture (v2.1)

Vendor-neutral, reusable blueprint for building **high-clarity cost, quota, usage, and alert dashboards** using `chinmaydhok.com`'s Material 3 dark & light palette. All patterns are sanitized — no organization-specific names, project IDs, billing accounts, or personal credentials appear in this guide.

---

## 1. Visual & Layout Grammar

Follow this exact top-to-bottom rhythm so every dashboard answers *"Am I safe, what needs attention, and which project is driving it?"* within 5 seconds:

1. **Hero Summary Banner (`.dash-hero`)**
   - Eyebrow (`PLATFORM · MONTH YEAR`) + clear title + live freshness badge (`● Updated HH:MM IST`, showing UTC on hover).
   - **One-sentence executive takeaway** (`X spent so far, forecasting Y across Z active projects`).
   - Quick-link pills (`Cloud Billing ↗`, `API Keys ↗`, `Quotas ↗`) and a single **Hero Gauge Ring** (`forecast vs. total budget`).
2. **Sticky Floating Control Bar (`.dash-bar`)**
   - Left segmented pill tabs (`Billing` · `Usage & Alerts` · `Governance`).
   - Middle active **filter chips** (each with a `×` dismiss button; hidden when empty).
   - Right controls: **`₹ INR` / `$ USD` live currency toggle**, collapsible **`Filters`** drawer (API, Project, Alert Level, `Clear all`), **`CSV` export**, and auto-appearing **`↑` Back-to-top** button (`scrollY > 180`).
3. **Actionable Findings Row (`.dash-findings`, 3-column desktop)**
   - Tone-coded icon well (`red` = critical / failing, `amber` = warning / unclaimed, `blue` = optimization / info, `green` = healthy).
   - Short plain-language finding headline + 1–2 sentence context.
   - Nested **`RECOMMENDED`** callout box inside every card stating the concrete next step.
   - Deep-link button (`Inspect project →`) and a centered **`Show all N findings`** toggle when > 3 findings exist.
4. **4 Executive KPI Cards (`.dash-kpis`)**
   - Identical compact height, colored `32×32` rounded icon tile, large tabular figure (`font-variant-numeric: tabular-nums`), concise delta pill (`▼ 1.2% vs prior month`).
   - Inline micro-visual per card:
     - Spend / Token rate → smooth **SVG sparkline**
     - Live / Credit balance → **`● LIVE` pill** + trend area curve
     - Quotas / Checks → **horizontal stacked split bar** (`Used %` vs `Free headroom %`)
     - Alert count → **5-rung threshold ladder** (`30% · 50% · 70% · 90% · 100%+`)
5. **Clickable Project Card Grid + Inline Spotlight Drawer (`.dash-pgrid` → `.dash-detail`)**
   - Quick sort/tier segmented pills (`Spend`, `Budget used`, `Forecast` or `All`, `Free`, `Credits`, `Review`).
   - Uniform cards: `project-id` + status badge, service chips, owner/billing label, **circular SVG progress ring** (`% of cap`), and key figure.
   - Selecting a card opens an **inline spotlight panel directly below the grid** (smooth scroll into view, `Close ×` button) — avoids full-screen modal fatigue.
6. **Sub-Tabbed `Explore` Section (`.dash-xtabs`)**
   - `Chart` (with a **`View as table`** toggle presenting the exact same numbers) + `Breakdown` + `Full Ledger` ending with a **sticky Totals footer row** summarizing every currently filtered row.

---

## 2. Data, Currency & Time Formatting Rules

- **Dual-currency accuracy:** Convert each billing line at its native exchange rate (`cost_usd` per line + blended monthly rate for rolled-up caps) so **% of budget stays identical** in both INR and USD views.
- **Indian compact number formatting:** Use `₹24.5K`, `₹57L`, `₹12.3Cr` on INR chart axes and tooltips (`en-IN` grouping in tables).
- **Timezone honesty:** Render timestamps in local operator timezone (e.g., `IST`) and surface `UTC` in hover tooltips. Grey out the current partial day's % delta because cloud billing exports lag by several hours.
- **Per-source failure states:** Never show stale `0` silently — flag any failed API source with a subtle banner and a **`Try again`** retry action.

---

## 3. Decoupled Read-Only Automation Architecture

Keep collection, storage, serving, and UI strictly separated so the dashboard stays cheap, auditable, and safe to automate:

```text
[Scheduled Collector Job]          (read-only IAM, non-interactive CLI/SDK)
        │  writes snapshot
        ▼
[data/snapshot.json + history]     (never commits raw secrets/real exports)
        │  served statically or via lightweight server
        ▼
[Hardened Web UI (index.html)]     (strict CSP, zero inline HTML from data)
        │
        ▼
[Alert Dispatcher]                 (threshold bands 30/50/70/90/100% + digest)
```

### Mandatory Guardrails
- **Non-interactive execution:** Always set `CLOUDSDK_CORE_DISABLE_PROMPTS=1` in automation scripts so CLI checks never hang on enable-API prompts.
- **Query cost ceilings:** Enforce hard byte caps (`max_bytes_billed`) on warehouse queries (e.g., `10 GB` incremental daily read, `80 GB` full backfill). Over-ceiling queries fail safely with ₹0 billed and trigger an alert.
- **Preserved manual inputs:** Where a vendor has no public API (e.g., spend caps or promo credit portals), store those explicitly in `config.json` / `snapshot.json` and label them clearly in the UI (`copied from console` / `estimated from cap`).
- **Least-privilege IAM:** Collector runs strictly read-only (`monitoring.viewer`, `iam.securityReviewer`, scoped custom read roles). **Never read or log API key values** — only key names, counts, and error statuses.
- **Separate environments:** Keep personal monitors (`PRIVATE` repo) and organizational dashboards strictly separated with zero cross-contamination of project IDs, billing IDs, or owner emails.

---

## 4. Security, Accessibility & CI Checklist

| Check | Requirement |
| :--- | :--- |
| **Strict CSP & XSS Safety** | Serve `script-src 'self'` (no `unsafe-inline` / `unsafe-eval`). Populate untrusted/collected values **strictly as text** (`textContent`), never `innerHTML`. |
| **Auth Boundary** | Gate billing dashboards behind SSO/IAP or keep the source repository `PRIVATE`. Never commit raw `out/`, `billing_store.json`, `history.json`, or credentials. |
| **Pure-CSS Contextual Tooltips** | Use `[data-tip]` + `::after` with `tabindex="0"` / `:focus-visible` for icon badges (`overflow: visible` on parent rows); hide on touch-only devices (`hover: none`). |
| **Automated CI Gate** | Run syntax checks (`py_compile`, `node --check`), JSON schema validation, Ruff + Bandit (Python), Gitleaks (secret scan), npm audit, and UI tests against an **anonymized fixture**. |
