# Margin Lens — Retail Profitability & Sales Insights (2014–2017)

> SQL-driven business analysis identifying margin leakage, discount 
> risk, and revenue concentration across 9,994 retail transactions.
> Built as part of my analyst portfolio for Deloitte application.

---

## Problem Statement

A retail superstore with $2.3M in revenue was operating at only 12% 
margin. The goal was to identify exactly where value was leaking — 
which products, regions, customers, and behaviours were destroying 
profit — and recommend specific actions to fix each issue.

---

## Tools Used

| Tool | Purpose |
|------|---------|
| SQL (SQLite) | Data analysis — 9 business queries |
| DB Browser for SQLite | Query execution and results |
| Microsoft Excel | Data cleaning and preparation |
| Power BI | Interactive dashboard |

---

## Dataset

- **Source:** Kaggle Superstore Dataset
- **Size:** 9,994 orders | 19 columns
- **Period:** January 2014 — December 2017
- **Cleaning:** Removed Row ID, standardised date formats, 
  eliminated duplicates, verified nulls

---

## Key Findings

- **Discount destruction:** Orders with 40%+ discount average 
  a loss of $106.71 — while zero-discount orders average +$66.90 profit
- **Tables sub-category** generates $206,965 revenue but loses 
  $17,725 in profit — every sale in this category costs money
- **Revenue concentration:** Top 10 customers represent a significant 
  share of total revenue — retention risk requires active management
- **Problem orders:** 20 identified transactions with discount >30% 
  and negative profit — combined losses exceed $50,000
- **Geographic gap:** New York City profit ($62,036) is more than 
  double second-ranked Los Angeles ($30,440)

---

## SQL Queries

| # | Query | Business Question |
|---|-------|------------------|
| 01 | Revenue Concentration Risk | Which customers drive disproportionate revenue? |
| 02 | Loss-Making Products | Which products are destroying margin? |
| 03 | Regional Underperformance | Which regions have thin margin despite high revenue? |
| 04 | Discount Impact Analysis | Does discounting drive profitable growth? |
| 06 | Sub-Category Profitability | Which sub-categories to prioritise vs phase out? |
| 07 | Shipping Mode Efficiency | Do premium shipping modes correlate with profit? |
| 08 | Monthly Sales Trend | What seasonality patterns exist? |
| 09 | Top Cities by Profit | Which cities generate the highest profit? |
| 10 | Problem Orders Audit | Which specific transactions caused the most loss? |

---

## Key Recommendations

1. **Cap discounts at 20%** — require manager approval above this 
   threshold. Potential annual recovery: $100,000+
2. **Discontinue or reprice Tables sub-category** — currently losing 
   $17,725 on $206,965 of revenue
3. **Assign dedicated account management** to top 10 customers to 
   protect $157,811 in concentrated revenue
4. **Build seasonal inventory calendar** — pre-position stock in 
   August for the consistent September sales spike

---

## Dashboard

Power BI dashboard available in `/dashboard/` folder.
PDF preview: [dashboard_overview.pdf](dashboard/dashboard_overview.pdf)

---

## How to Run the Queries

1. Download DB Browser for SQLite from sqlitebrowser.org
2. Open `sales_analysis.db` or import `data/superstore_clean.csv`
3. Open any `.sql` file from the `/sql_queries/` folder
4. Paste into the Execute SQL tab and run

*Prepared by Laxmi | Analyst Application | Deloitte*
