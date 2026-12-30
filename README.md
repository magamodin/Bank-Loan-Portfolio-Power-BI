# 🏦 Meridian Bank | Loan Portfolio Dashboard

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge) ![DAX](https://img.shields.io/badge/DAX-37_measures-6200ff?style=for-the-badge) ![Power Query](https://img.shields.io/badge/Power_Query-217346?style=for-the-badge)

A Power BI report on a bank's loan portfolio that answers three questions: **How is the portfolio growing? Where is the credit risk? Which branches are behind plan?** Light and dark themes.

> All data is synthetic course data. Meridian Bank and its customers are not real.

## Demo
![Demo](images/demo.gif)

### [Loan Portfolio Overview →](pages/01_overview.md)
Portfolio, rate, active loans, disbursement, NPL balance and plan progress, with product, channel and loan size breakdowns.

[![Loan Portfolio Overview](images/01_overview_light.png)](pages/01_overview.md)

### [Plan by Branch →](pages/02_overview_branches.md)
Disbursement plan execution and status for every branch, with a branch map.

[![Plan by Branch](images/02_overview_branches_light.png)](pages/02_overview_branches.md)

### [Risk and Delinquencies →](pages/03_risk.md)
NPL, overdue balance, overdue rate and days past due by region, score band, product and DPD bucket.

[![Risk and Delinquencies](images/03_risk_light.png)](pages/03_risk.md)

### [Risk by Branch →](pages/04_risk_branches.md)
Portfolio, overdue rate, NPL and risk status for every branch.

[![Risk by Branch](images/04_risk_branches_light.png)](pages/04_risk_branches.md)

### [Trend and Plan Performance →](pages/05_trend.md)
2026 against 2025 by month and product, plus execution by region and branch.

[![Trend and Plan Performance](images/05_trend_light.png)](pages/05_trend.md)

### [Branch Details →](pages/06_branch_details.md)
Monthly disbursement, portfolio by product and the most overdue customers.

[![Branch Details](images/06_branch_details_light.png)](pages/06_branch_details.md)

## Key findings
Data runs to November 2026.

- Portfolio is 33.27M AZN across 2,135 active loans, with an average rate of 17.64%.
- 18.8M was disbursed in 2026, 17.14% more than in the same period of 2025.
- The 21M plan is 89.58% filled. Binagadi, Ganja-1, Nakhchivan, Nasimi and Quba are behind plan.
- Overdue rate is 10.24% and NPL is 4.20% (1.40M).
- Credit cards in the Poor score band have the highest overdue rate (58.78%).
- Binagadi, Khirdalan, Mingachevir and Sumqayit-2 are high risk.

## Data model
![Animated data model](images/data_model.svg)

## DAX
37 measures for portfolio, risk, plan execution and year-over-year comparison. See [DAX_Reference.md](DAX_Reference.md).

## Repository structure
```
├── Meridian_Bank.pbix
├── README.md
├── DAX_Reference.md
├── data/          source tables (.xlsx)
├── images/        screenshots, demo GIF, data model
├── pages/         one page per report view
└── powerquery/    load queries
```

## How to open
Open `Meridian_Bank.pbix` in Power BI Desktop. To refresh, point **Data source settings** to the files in `data/`. The map needs an internet connection.

## Skills
Power Query · Data modeling · DAX · Time intelligence · Credit risk analysis · Dashboard design

## Author
Mahammad Mammadov · [GitHub](https://github.com/magamodin) · [LinkedIn](https://www.linkedin.com/in/mehammad-mammadov)
