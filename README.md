# Bank Customer Churn Analysis

End-to-end analysis of credit card customer churn using **Excel**, **SQL (MySQL)** and **Power BI**.

![Dashboard preview](images/dashboard.png)

## Business Question

Which customers are leaving the bank, and what early warning signs can the bank act on?

## Dataset

- [Credit Card Customers (BankChurners)](https://www.kaggle.com/) - Kaggle
- 10,127 customers, 21 columns (demographics, card info, transactions, behavior)

## Tools

| Tool | Used for |
|------|----------|
| Excel | Data cleaning, pivot tables |
| MySQL | Analysis with window functions and CTEs |
| Power BI | Interactive dashboard |

## Key Findings

| # | Finding | Evidence |
|---|---------|----------|
| 1 | Overall churn rate | **16.1%** of customers churned (1,627 of 10,127) |
| 2 | Inactivity is a strong signal | Churn rises from **4.5%** (1 inactive month) to **29.9%** (4 months) |
| 3 | More bank contacts = more churn | Churn rises from **1.8%** (0 contacts) to **33.5%** (5 contacts); all 54 customers with 6 contacts churned |
| 4 | Fewer products = higher churn | **27.8%** churn with 2 products vs **10.5%** with 6 |
| 5 | Lower activity | Churned customers averaged **45** transactions vs **69** for retained |
| 6 | Demographics matter little | Differences by income, education, marital status and age are small compared with behavior |

## Recommendations

1. **Re-engage after 2 months of inactivity**, before churn reaches the 29.9% seen at 4 months (Finding 2).
2. **Review the contact strategy.** Customers contacted 4+ times are at very high risk, which may mean repeated contacts signal unresolved complaints rather than helping retention (Finding 3).
3. **Cross-sell additional products** to customers holding only 2 products (Finding 4).
4. **Monitor transaction volume** as an early warning metric, flagging customers whose activity drops toward the ~45 transactions level (Finding 5).
5. **Target by behavior, not demographics**, since behavioral signals separate churners far better (Finding 6).

## Limitations

- The data is a public Kaggle dataset, not live bank data.
- Findings show **correlation, not causation**. For example, frequent contacts may be a *result* of customer problems, not their cause.
- No predictive model was built; this is descriptive analysis.

## Repository Structure

```
bank_churn_analysis/
├── data/
│   └── bank_churners_raw.csv
├── sql/
│   └── bank_churners.sql
├── dashboard/
│   └── bank_dashboard.pbix
├── images/
│   └── dashboard.png
└── README.md
```

