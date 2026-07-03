# Customer Churn Analysis

[![Python](https://img.shields.io/badge/Python-3.9%2B-blue)](https://python.org)
[![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow)](https://powerbi.microsoft.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-green)](LICENSE)

A comprehensive data analysis project to analyze customer churn patterns, identify high-risk segments, and provide data-driven retention recommendations. Built as part of the **Horizon Internship** program.

---

## Project Overview

Customer churn (customer attrition) is a critical metric for subscription-based businesses. This project analyzes **7,043 customers** across **24 features** to understand why customers leave, who is at risk, and how to retain them.

**Key Findings:**
- **26.5%** overall churn rate (1,869 customers)
- Month-to-month contracts churn at **42.7%** vs **2.8%** for 2-year contracts
- First-year customers churn at **47.4%** — the highest risk period
- Electronic check users churn at **45.3%** — highest by payment method

---

## Repository Structure

```
Customer-Churn-Analysis/
│
├── data/
│   ├── raw/                              # Raw dataset
│   └── cleaned/                          # Cleaned & feature-engineered dataset
│
├── notebooks/                            # Jupyter notebooks (EDA, modeling)
│
├── sql/                                  # 23 analysis SQL queries
│   └── churn_analysis_queries.sql
│
├── dashboard/                            # Power BI design document
│   └── dashboard_design.md
│
├── reports/                              # Business insights & recommendations
│   ├── eda_summary_report.txt
│   └── business_recommendations.md
│
├── images/                               # Visualizations & screenshots
│   ├── 01_churn_distribution.png
│   ├── 02_gender_churn.png
│   ├── 03_senior_citizen_churn.png
│   ├── 04_contract_churn.png
│   ├── 05_payment_method_churn.png
│   ├── 06_internet_service_churn.png
│   ├── 07_monthly_charges_dist.png
│   ├── 08_tenure_dist.png
│   ├── 09_total_charges_dist.png
│   ├── 10_correlation_heatmap.png
│   ├── 11_tenure_group_churn.png
│   ├── 12_charge_category_churn.png
│   ├── 13_service_count_churn.png
│   └── 14_partner_dependents_churn.png
│
├── src/                                  # Python scripts
│   ├── data_cleaning.py                  # Data cleaning pipeline
│   └── eda.py                            # Exploratory Data Analysis
│
├── .gitignore
├── LICENSE
├── README.md
└── requirements.txt
```

---

## Dataset

**Source:** IBM Telco Customer Churn Dataset  
**Records:** 7,043 customers  
**Features:** 21 original + 3 engineered (TenureGroup, ChargeCategory, TotalServices)  
**Target:** `Churn` (Yes/No)

### Features
- **Demographics:** gender, SeniorCitizen, Partner, Dependents
- **Account:** tenure, Contract, PaperlessBilling, PaymentMethod
- **Services:** PhoneService, InternetService, OnlineSecurity, TechSupport, etc.
- **Financial:** MonthlyCharges, TotalCharges

---

## Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/Customer-Churn-Analysis.git

# Navigate to project
cd Customer-Churn-Analysis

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
Cleans raw data, handles missing values, fixes datatypes, and creates features.

### 2. Exploratory Data Analysis
```bash
python src/eda.py
```
Generates 14 visualizations + summary report in `images/` and `reports/`.

### 3. SQL Analysis
Run `sql/churn_analysis_queries.sql` against your database or explore queries directly.

### 4. Power BI Dashboard
Open `dashboard/dashboard_design.md` for the dashboard layout specification.

---

## Dashboard Preview

### Page 1: Executive Overview
| KPI Cards | Donut Chart | Stacked Bar |
|-----------|-------------|-------------|
| Total Customers: 7,043 | Churn split | Churn by contract |
| Total Churned: 1,869 | 26.5% churned | Month-to-month: 42.7% |
| Retention Rate: 73.5% | 73.5% retained | Two year: 2.8% |

### Page 2: Deep Dive Analysis
- Tree Map: Internet Service churn
- Column Chart: Service count vs churn
- Heatmap: Correlation matrix
- Gauge: Revenue lost ($139K/month)

---

## Business Insights

### Top 5 Findings
1. **Contract length is the strongest churn predictor** — Month-to-month customers churn 15x more than 2-year contracts
2. **First year is critical** — 47% churn in 0-12 months drops to 2.6% after 5 years
3. **Payment method matters** — Electronic check users churn at double the rate of auto-pay users
4. **Service bundling drives retention** — Customers with 7+ services have <10% churn
5. **Senior citizens need attention** — 41.7% churn rate, significantly above average

### Revenue Impact
- **$1.67M** annual revenue lost to churn
- **$139K** monthly recurring revenue at risk
- Acquiring a new customer costs **5-7x** more than retaining an existing one

---

## Technologies Used

- **Python** (Pandas, NumPy, Matplotlib, Seaborn) — Data cleaning & EDA
- **SQL** — 23 analytical queries for business insights
- **Power BI** — Interactive dashboard with KPIs, charts, slicers
- **Excel** — Data exploration and validation
- **Jupyter Notebook** — Interactive analysis environment
- **Git/GitHub** — Version control and project hosting

---

## Future Enhancements

- [ ] Machine Learning churn prediction model (Logistic Regression, Random Forest, XGBoost)
- [ ] Real-time churn scoring API
- [ ] Customer segmentation using clustering (K-Means)
- [ ] A/B testing framework for retention offers
- [ ] Automated weekly churn report generation
- [ ] Integration with CRM systems for proactive alerts

---

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

## Author

**Data Analyst**  
Horizon Internship — Customer Churn Analysis Project

---

*If you find this project useful, please ⭐ star the repository!*
