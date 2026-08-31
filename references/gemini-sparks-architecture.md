# Gemini Sparks Architecture & Phase 2 Blueprint

This document details how Gemini Sparks integrate with Google Drive/Sheets, how to programmatically update and run them via GCP / Google Apps Script, and provides the complete blueprint for the **Phase 2: Enterprise Deal Registration & Outreach Orchestrator** Spark.

---

## 1. How Drive / Sheets Integration Works in Gemini Sparks

### A. Web UI / Workspace Connector Mechanism
In the Gemini web app (Gemini Advanced / Gemini for Workspace):
1. **Tool Binding:** When `@Google Sheets` or `@Google Drive` is toggled under *Skills & apps*, Gemini uses your OAuth Workspace token to search, read, and append rows directly to your files.
2. **File Binding:** 
   - You can attach your Google Sheet directly in the **`Files`** drawer of the Spark editor.
   - Alternatively, specify the exact title in your system instructions: `Target Sheet: "Enterprise IT Pipeline Tracker"`.
3. **Updating Configuration:**
   - Click the Spark menu (three dots `⋮` in the top right of your Spark UI) → **Edit Spark**.
   - You can edit the base prompt, add/remove attached skills (`gemini-spark-instructions`, `icp-prospect-discovery`), adjust execution schedules, and upload reference files (such as OEM partner product catalogs or standard pricing tiers).

---

## 2. GCP & Programmatic Automation Methods

If you want to automate, version-control, or trigger the Spark via Google Cloud Platform (GCP) or Google Workspace:

### Method A: Google Apps Script (Zero-Infrastructure Cloud Execution)
Run directly inside your Google Sheet on a time-driven trigger (Mon/Thu):
* Uses Google Apps Script `UrlFetchApp` with the **Gemini API** (`gemini-2.0-flash` / `gemini-1.5-pro` with Google Search Tool grounding).
* Reads rows with status `"New Lead"`, queries Gemini for deep qualification and deal registration preparation, and writes the output back to the sheet automatically.

### Method B: GCP Cloud Functions + Cloud Scheduler + Vertex AI
For enterprise production workflows:
1. **Cloud Scheduler:** Triggers a Pub/Sub topic every Monday & Thursday at 9:00 AM IST.
2. **Cloud Function (Python):** 
   - Uses `google-cloud-aiplatform` (Vertex AI SDK with `gemini-1.5-pro` / `gemini-2.0`).
   - Uses `google-api-python-client` with a Service Account authorized for Google Drive/Sheets.
   - Performs web scraping / Search Grounding, scores ICP, checks OEM channel alignment (Tej Info Inn), and updates the spreadsheet.

---

## 3. Phase 1 vs. Phase 2 Overview

```
┌────────────────────────────────────────────────────────┐
│                   PHASE 1 SPARK                        │
│        Prospect Discovery & Pipeline Ingestion         │
│                                                        │
│  • Monitors BLR & HYD tech funding / hiring signals    │
│  • Filters by ICP (50-500 employees, SaaS/IT/Fintech)  │
│  • Discovers decision-makers (IT/Ops/Eng leadership)   │
│  • Logs structured rows to "Enterprise IT Pipeline"    │
└───────────────────────────┬────────────────────────────┘
                            │ (Status: "New Lead")
                            ▼
┌────────────────────────────────────────────────────────┐
│                   PHASE 2 SPARK                        │
│     Enterprise Deal Registration & Outreach Engine      │
│                                                        │
│  • Pulls "New Lead" entries from Google Sheets         │
│  • Generates OEM Deal Registration Dossier (Dell/Len) │
│  • Computes Bill of Materials (BOM) & Tier Margins     │
│  • Drafts hyper-personalized Email & LinkedIn InMail   │
│  • Updates status to "Deal Registered & Outreach Ready"│
└────────────────────────────────────────────────────────┘
```

---

## 4. Phase 2 Spark Specification: Deal Registration & Outreach Engine

### Spark Metadata
* **Name:** `Enterprise IT Deal Registration & Outreach Orchestrator`
* **Trigger / Schedule:** `Weekly on Tue, Fri at 10:00 AM` (Runs 24h after Phase 1 discovery)
* **Skills & Apps:** `Google Sheets`, `Google Docs`, `Gmail`, `Google Search`, `Computer`

---

### Skill 1: `oem-deal-registration` (Custom Skill Prompt)

```markdown
# Role & Purpose
You are an OEM Channel Strategy & Deal Registration Specialist working with Tejaswi Info Innovations (Tej Info Inn).
Your goal is to take qualified leads from the "Enterprise IT Pipeline Tracker" and prepare official OEM Deal Registration dossiers for Dell Technologies and Lenovo Commercial.

# Deal Registration Requirements
For each company marked "New Lead":
1. Bill of Materials (BOM) Estimation:
   - Developer Tier: Dell Latitude 5440/7440 or Lenovo ThinkPad T14 Gen 4 (64-bit, 32GB RAM, i7/vPro)
   - Heavy Compute Tier: Dell Precision 3581 / Lenovo ThinkPad P16s
   - Infrastructure Tier: PowerEdge R660 / ThinkSystem SR650 for on-prem data/caching needs
2. Partner Justification:
   - State Tejaswi Info Innovations (Hyderabad) as the authorized tier partner.
   - Highlight multi-region delivery capability across Hyderabad/Telangana and Bengaluru tech parks.
3. Deal Protection:
   - Formulate project code names and estimated procurement volume ($25k - $250k).
```

---

### Skill 2: `personalized-outreach-engine` (Custom Skill Prompt)

```markdown
# Purpose
Generate high-converting, consultative cold outreach sequences tailored to enterprise IT decision-makers.

# Outreach Rules
1. Never use generic corporate jargon. Reference the specific growth trigger (e.g., "$12M Series A round", "new office in Hitec City / Whitefield", "hiring 40+ engineers").
2. Value Proposition: Lead with supply-chain reliability, OEM direct pricing through Tier-1 registration, and rapid SLA hardware fulfillment in South India.
3. Formats to Generate:
   - Touch 1 (Email): Short hook (under 120 words) + Growth milestone context + Hardware delivery value proposition + Soft CTA.
   - Touch 2 (LinkedIn InMail): Ultra-concise (under 75 words) focused on procurement lead times and Dell/Lenovo partner pricing.

# Output Schema
Append the generated outreach draft and OEM deal registration summary directly into the target Google Sheet under columns 'Outreach Draft' and 'OEM Dossier'.
```

---

### Skill 3: `commercial-quote-calculator` (Custom Skill Prompt)

```markdown
# Margin & Fulfillment Logic
- Standard OEM Gross Margin Target: 12% – 18% on volume hardware packages.
- Value-Add Services: Asset tagging, customized OS image provisioning, and same-day swap warranty in Hyderabad/Bengaluru (+5% margin).
- Payment Terms: Standard 30-day enterprise net vs. CapEx leasing alternatives.
```
