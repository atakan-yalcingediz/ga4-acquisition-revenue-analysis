# GA4 Acquisition & Revenue Analysis (Excel & SQL)

An end-to-end marketing analytics portfolio project examining **acquisition channel efficiency**, **device-based checkout funnels**, and **product conversion anomalies** using Google Analytics 4 (GA4) e-commerce data.

**Tools Used:** Google Analytics 4 (GA4) • SQL (SQLite) • Microsoft Excel

---

## Project Objective
To evaluate marketing channel performance without fabricating missing cost data, pinpoint the exact stage causing mobile revenue leakage, and translate analytical findings into actionable business recommendations and an A/B testing roadmap.

## Dataset & Methodology
- **Source:** GA4 E-Commerce export (**442,794** total sessions | **$1,164,800.98** total revenue).
- **Tools Used:** Microsoft Excel (Executive Dashboard, KPI Cards, What-If Modeling) & SQLite / DB Browser for SQLite.
- **Methodological Constraint:** Because ad-spend/cost data is absent from the GA4 export, traditional ROI/ROAS cannot be calculated reliably. Instead, **Revenue per Session (RPS = Total Revenue / Sessions)** is used as the primary channel efficiency metric.

---

## Executive Dashboard
![Executive Summary](images/executive-summary.JPG)

---

## Key Findings

### 1. Channel Efficiency & Tracking Anomaly
- **High Performer:** **Email** generates **$6.56 RPS**, proving to be the strongest legitimately attributed channel.
- **Low Efficiency:** **Paid Search** drives **$0.69 RPS**—roughly one-fifth of **Organic Search** (**$3.55 RPS**)—signaling potential keyword targeting or landing page misalignment.
- **Tracking Anomaly:** **Unassigned** traffic shows **$9.90 RPS** and accounts for **15.52% of total revenue**, pointing to broken UTM tagging or attribution issues that require an immediate audit.

![Revenue per Session by Channel](images/channel-rps-analysis.JPG)

### 2. Mobile Checkout Drop-off
- Overall **Desktop CVR (11.56%)** is **3.9x higher** than **Mobile CVR (2.96%)**.
- The steepest drop-off occurs at the final checkout step: **69.61% abandonment on Mobile** (410 of 589 users) vs. **41.21% on Desktop**.

![Device Conversion Funnel and Checkout Abandonment](images/funnel-analysis.JPG)

### 3. Product Conversion Anomalies
- SQL segmentation (`CASE WHEN` & `RANK()`) surfaced high-traffic products with **0 sales** across multiple periods (e.g., *Black Sesame Vest* in 7d, *New York Heavyweight Pullover* in 28d, *White Sesame Women's Jacket* in 90d), alongside top performers such as *Driftwood 1/4 Zip* and *Chrome Dino Cozy Cabin Scarf*.

---

## Business Impact & What-If Scenario
Improving Mobile checkout completion from **30.39% to 45.00%** (based on the 589 users who initiated checkout) would lift mobile orders from **179 to 265**—delivering **+86 incremental orders**.

## Proposed Next Step: A/B Testing Plan
Since the dataset is historical, an A/B test cannot be run retrospectively; however, the following experiment is proposed to validate the mobile UX fix:
- **Hypothesis:** Replacing the multi-step mobile checkout with a single-page flow featuring express wallets (Apple Pay / Google Pay) will reduce abandonment from **69.61%**.
- **Control (A) vs. Variant (B):** Current multi-step checkout (30.39% completion) vs. streamlined one-page express checkout.
- **Primary Metric:** Mobile checkout completion rate (target: **45.00%**).
- **Guardrail Metrics:** Page load time and refund/error rate.

---

## Repository Structure
```text
ga4-acquisition-revenue-analysis/
├── README.md
├── data/
│   ├── channels.csv
│   ├── funnel.csv
│   └── products.csv
├── excel/
│   └── ga4_acquisition_revenue_analysis.xlsx
├── sql/
│   └── queries.sql
└── images/
    ├── executive-summary.JPG
    ├── channel-rps-analysis.JPG
    └── funnel-analysis.JPG
