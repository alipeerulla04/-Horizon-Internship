# GitHub Setup Guide

## Repository Creation

### Option 1: Create a single portfolio repository (recommended)
Create one GitHub repo: `Horizon-Internship` containing both projects.

### Option 2: Two separate repositories
Create two repos: `Customer-Churn-Analysis` and `Sales-Performance-Dashboard`.

---

## Git Commands

### Initialize local repository
```bash
# Navigate to the root folder
cd "C:\Users\ali peerulla\Horizon-Internship"

# Initialize git
git init

# Add all files
git add .

# First commit
git commit -m "Initial commit: Horizon Internship projects

- Customer Churn Analysis: complete data pipeline with EDA, SQL, Power BI design
- Sales Performance Dashboard: complete sales analytics pipeline"
```

### Connect to remote (Option 1 — single repo)
```bash
# Create repo on GitHub first, then:
git remote add origin https://github.com/yourusername/Horizon-Internship.git
git branch -M main
git push -u origin main
```

### Connect to remote (Option 2 — separate repos)
```bash
# For Customer-Churn-Analysis
cd "C:\Users\ali peerulla\Horizon-Internship\Customer-Churn-Analysis"
git init
git add .
git commit -m "Initial commit: Customer Churn Analysis project"
git remote add origin https://github.com/yourusername/Customer-Churn-Analysis.git
git branch -M main
git push -u origin main

# For Sales-Performance-Dashboard
cd "C:\Users\ali peerulla\Horizon-Internship\Sales-Performance-Dashboard"
git init
git add .
git commit -m "Initial commit: Sales Performance Dashboard project"
git remote add origin https://github.com/yourusername/Sales-Performance-Dashboard.git
git branch -M main
git push -u origin main
```

---

## Commit Strategy

| Stage | Commit Message | Description |
|-------|---------------|-------------|
| 1 | `Initial commit: project structure` | Folder structure, .gitignore, LICENSE |
| 2 | `Add raw datasets` | Original datasets in data/raw/ |
| 3 | `Add data cleaning pipeline` | data_cleaning.py + cleaned data |
| 4 | `Add EDA and visualizations` | eda.py + images/ output |
| 5 | `Add SQL queries (23)` | SQL analytical queries |
| 6 | `Add Power BI dashboard design` | Dashboard layout document |
| 7 | `Add business insights & reports` | Reports with recommendations |
| 8 | `Add README and documentation` | Complete project documentation |
| 9 | `Final polish` | Clean up, final review |

### Example commit flow:
```bash
git add data/raw/
git commit -m "Add raw datasets for both projects"

git add src/data_cleaning.py data/cleaned/
git commit -m "Add data cleaning pipeline with feature engineering"

git add src/eda.py images/ reports/
git commit -m "Add EDA with 15+ visualizations and summary reports"

git add sql/
git commit -m "Add 23 analytical SQL queries per project"

git add dashboard/
git commit -m "Add Power BI dashboard design documentation"

git add .gitignore LICENSE requirements.txt
git commit -m "Add project configuration files"

git add README.md
git commit -m "Add comprehensive README with business insights"
```

---

## GitHub Topics

Add these topics to each repository:

### Customer-Churn-Analysis
```
customer-churn, churn-analysis, data-analytics, python, pandas,
power-bi, sql, data-visualization, exploratory-data-analysis,
telecom, customer-retention, business-intelligence, internship
```

### Sales-Performance-Dashboard
```
sales-analytics, sales-dashboard, data-analytics, python, pandas,
power-bi, sql, data-visualization, exploratory-data-analysis,
retail-analytics, business-intelligence, kpi-dashboard, internship
```

---

## GitHub Repository Description

### Customer-Churn-Analysis
> "Analyzed 7,043 customers to identify churn drivers using Python, SQL, and Power BI. Delivered data-driven retention strategies that could save $1.67M in annual revenue."

### Sales-Performance-Dashboard
> "Built a complete sales analytics pipeline for 9,994 orders. Uncovered $200K+ growth opportunities through Python EDA, 23 SQL queries, and a professional Power BI dashboard."

---

## Profile README Badges (Optional)
Add to your GitHub profile README:
```markdown
[![Customer Churn](https://img.shields.io/badge/Project-Customer_Churn_Analysis-blue)](https://github.com/yourusername/Customer-Churn-Analysis)
[![Sales Dashboard](https://img.shields.io/badge/Project-Sales_Performance_Dashboard-green)](https://github.com/yourusername/Sales-Performance-Dashboard)
```
