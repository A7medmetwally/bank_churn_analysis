# Bank Customer Churn Analysis

End-to-end analysis of credit card customer churn using Excel, SQL (MySQL) and Power BI.

## Business Question
Which customers are leaving the bank, and what early warning signs can the bank act on?

## Dataset
- [Credit Card Customers (BankChurners)](https://www.kaggle.com/datasets/sakshigoyal7/credit-card-customers) - Kaggle
- 10,127 customers, 21 columns (demographics, card info, transactions, behavior)

## Tools
Excel (cleaning, pivots) | MySQL (analysis, window functions, CTEs) | Power BI (dashboard)

## Key Findings
- **16.1%** of customers churned (1,627 of 10,127).
- **Inactivity:** churn rises from 4.5% (1 inactive month) to 29.9% (4 months).
- **Contacts with the bank:** churn rises from 1.8% (0 contacts) to 33.5% (5 contacts); all 54 customers with 6 contacts churned.
- **Products held:** 27.8% churn with 2 products vs 10.5% with 6.
- **Transactions:** churned customers averaged 45 transactions vs 69 for retained.
- **Demographics matter little:** differences by income, education, marital status and age are small compared with behavior.

## Recommendations
1. Re-engage customers after 2 months of inactivity.
2. Escalate customers with 4+ contacts to a retention team.
3. Cross-sell to customers holding only 1-2 products.

## Data Cleaning
- Removed the two Naive Bayes columns that came with the dataset.
- Standardized gender values (M/F to Male/Female).
- Kept "Unknown" as its own category in income, education and marital status.

## Dashboard
![Overview](powerbi/screenshots/01_overview.png)
![Behavior](powerbi/screenshots/02_behavior.png)
![Profile](powerbi/screenshots/03_profile.png)

## Repository Structure
- `sql/` - analysis queries, each commented with the business question
- `powerbi/` - dashboard (.pbix) and screenshots
- `excel/` - cleaning and pivot tables

## Limitations
Small groups (such as 6 contacts, n=54, and Platinum cards, n=20) give unstable percentages. Results show association, not causation.
