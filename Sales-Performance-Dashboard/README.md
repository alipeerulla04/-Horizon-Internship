# Sales Performance Dashboard

[![Python](https://img.shields.io/badge/Python-3.9%2B-blue)](https://python.org)
[![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow)](https://powerbi.microsoft.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-green)](LICENSE)

A comprehensive sales analytics project analyzing **9,994 orders** across **4 years (2014-2017)** to uncover revenue drivers, profitability patterns, and growth opportunities. Built as part of the **Horizon Internship** program.

---

## Project Overview

This project transforms raw transactional sales data into actionable business intelligence through systematic data cleaning, exploratory analysis, SQL querying, and a professional Power BI dashboard.

**Key Findings:**
- **$2.3M** total revenue with **12.4%** profit margin ($286K profit)
- Technology leads all categories with **$836K** sales and **17.3%** margin
- **Q4 holiday season** drives 30%+ above-average sales
- West region outperforms South region by **86%** in sales

---

## Repository Structure

```
Sales-Performance-Dashboard/
│
├── data/
│   ├── raw/                            # Raw Superstore dataset
│   └── cleaned/                        # Cleaned & feature-engineered dataset
│
├── notebooks/                          # Jupyter notebooks (EDA, analysis)
│
├── sql/                                # 23 analytical SQL queries
│   └── sales_analysis_queries.sql
│
├── dashboard/                          # Power BI design document
│   └── dashboard_design.md
│
├── reports/                            # Business insights & recommendations
│   ├── eda_summary_report.txt
│   └── business_insights.md
│
├── images/                             # Visualizations & screenshots
│   ├── 01_monthly_sales_trend.png
│   ├── 02_yearly_sales.png
│   ├── 03_category_sales.png
│   ├── 04_subcategory_sales.png
│   ├── 05_region_sales.png
│   ├── 06_profit_by_category.png
│   ├── 07_top_products.png
│   ├── 08_top_customers.png
│   ├── 09_sales_profit_trend.png
│   ├── 10_discount_analysis.png
│   ├── 11_shipping_mode_sales.png
│   ├── 12_segment_sales.png
│   ├── 13_quarterly_sales.png
│   ├── 14_state_sales.png
│   └── 15_profit_margin_dist.png
│
├── src/                                # Python scripts
│   ├── data_cleaning.py                # Data cleaning pipeline
│   └── eda.py                          # Exploratory Data Analysis
│
├── .gitignore
├── LICENSE
├── README.md
└── requirements.txt
```

---

## Dataset

**Source:** Sample Superstore (Tableau Public Dataset)  
**Records:** 9,994 orders  
**Columns:** 21 original + 8 engineered  
**Period:** January 2014 - December 2017

### Features
- **Order Details:** Order ID, Order Date, Ship Date, Ship Mode
- **Customer:** Customer ID, Name, Segment (Consumer/Corporate/Home Office)
- **Location:** Country, City, State, Postal Code, Region
- **Product:** Product ID, Category, Sub-Category, Product Name
- **Financial:** Sales, Quantity, Discount, Profit

---

## Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/Sales-Performance-Dashboard.git

# Navigate to project
cd Sales-Performance-Dashboard

# Create virtual environment
python -m venv venv

# Activate (Windows)
venv\Scripts\activate

# Activate (Mac/Linux)
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt
```

---

## Usage

### 1. Data Cleaning
```bash
python src/data_cleaning.py
```
Cleans raw data, handles outliers, creates date-based features and derived metrics.

### 2. Exploratory Data Analysis
```bash
python src/eda.py
```
Generates 15 visualizations + comprehensive summary report.

### 3. SQL Analysis
Run `sql/sales_analysis_queries.sql` against your database for 23 analytical queries covering revenue, products, regions, customers, and profitability.

### 4. Power BI Dashboard
Open `dashboard/dashboard_design.md` for the complete dashboard layout specification.

---

## Dashboard Preview

### Page 1: Executive Overview
| KPI Cards | Line Chart | Bar Charts |
|-----------|-----------|------------|
| Total Sales: $2.3M | Monthly Sales Trend | Sales by Category |
| Total Profit: $286K | Sales vs Profit overlay | Sales by Region |
| Total Orders: 5,009 | YoY comparison | Top 10 Products |
| Avg Order Value: $459 | | |

### Page 2: Deep Dive Analysis
- Tree Map: Profit by Category
- Scatter Plot: Discount vs Profit Impact
- Map: Sales by State
- Ribbon Chart: Segment trends
- Pie Chart: Shipping Mode distribution

---

## Business Insights

### Top 5 Findings
1. **Technology drives profitability** — 17.3% margin vs Furniture's 2.4%
2. **Discounts above 30% destroy profit** — every order with >30% discount loses money
3. **Q4 is peak season** — November sales are 40% above monthly average
4. **West & East dominate** — 60% of total revenue comes from these regions
5. **Consumer segment leads** — 51% of revenue, but Corporate has higher per-order profit

### Revenue Impact
- **$1.67M** potential revenue recovery by optimizing discount strategy
- **$200K+** growth opportunity in South and Central regions
- **15%** margin improvement possible through furniture pricing review

---

## Technologies Used

- **Python** (Pandas, NumPy, Matplotlib, Seaborn) — Data cleaning & EDA
- **SQL** — 23 analytical queries for business insights
- **Power BI** — Interactive dashboard with KPIs, charts, maps, slicers
- **Excel** — Data validation and exploration
- **Jupyter Notebook** — Interactive analysis
- **Git/GitHub** — Version control

---

## Future Enhancements

- [ ] Predictive sales forecasting using time series models (ARIMA, Prophet)
- [ ] Customer segmentation using RFM analysis and K-Means clustering
- [ ] Inventory optimization model based on historical demand patterns
- [ ] Real-time sales monitoring dashboard with live data connection
- [ ] Automated weekly sales report generation (PDF/Email)
- [ ] Product recommendation engine using market basket analysis
- [ ] Profitability optimization model for discount and pricing strategy

---

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

## Author

**Data Analyst**  
Horizon Internship — Sales Performance Dashboard Project

---

*If you find this project useful, please ⭐ star the repository!*
