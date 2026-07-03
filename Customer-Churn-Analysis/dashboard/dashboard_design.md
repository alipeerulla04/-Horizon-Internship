# Customer Churn Analysis - Power BI Dashboard Design

## Overview
A professional 2-page Power BI dashboard for tracking customer churn metrics, identifying high-risk segments, and supporting retention strategy decisions.

---

## Page 1: Executive Overview

### KPI Cards (Top Row)
| KPI | Description | Default Value |
|-----|-------------|---------------|
| Total Customers | 7,043 | Count of all customers |
| Total Churned | 1,869 | Customers who left |
| Retention Rate | 73.5% | Retained customers % |
| Avg Monthly Charges | $64.76 | Average MRR per customer |
| Avg Tenure | 32.4 months | Average customer lifespan |

### Visuals

**1. Churn Distribution (Donut Chart)**
- Legend: Churned (Red) / Retained (Blue)
- Shows 26.5% churn rate prominently
- Position: Top left

**2. Churn by Contract Type (Stacked Bar Chart)**
- X-axis: Contract Type (Month-to-month, One year, Two year)
- Y-axis: Customer Count
- Color: Churn status
- Insight callout: "Month-to-month: 42.7% churn rate"

**3. Monthly Charges vs Tenure (Scatter Plot)**
- X-axis: Tenure (months)
- Y-axis: Monthly Charges ($)
- Color: Churn status
- Shows high-charge, low-tenure cluster churning

**4. Churn by Payment Method (Horizontal Bar Chart)**
- Shows churn rate per payment method
- Highlight electronic check as highest risk

**5. Churn Trend by Tenure Group (Line Chart)**
- X-axis: Tenure Groups
- Y-axis: Churn Rate (%)
- Shows sharp decline in churn as tenure increases

### Slicers (Right Sidebar)
- Gender: Male / Female
- Contract Type: Multi-select
- Internet Service: DSL / Fiber optic / No
- Senior Citizen: Yes / No

---

## Page 2: Deep Dive Analysis

### Visuals

**1. Internet Service Churn (Tree Map)**
- Blocks: Internet Service type
- Size: Customer count
- Color: Churn rate intensity

**2. Service Count vs Churn (Column Chart)**
- X-axis: Number of services (1-8)
- Y-axis: Churn rate (%)
- Clear downward trend

**3. Payment Method Analysis (Stacked Column)**
- Payment method on X-axis
- Stacked by Churn status

**4. Correlation Heatmap (Matrix)**
- tenure, MonthlyCharges, TotalCharges, TotalServices vs Churn
- Color gradient: Red (positive) to Blue (negative)

**5. Revenue Impact Gauge**
- Total monthly revenue lost gauge: ~$139K
- Format: Dial gauge with red/yellow/green zones

### Filters (Page Level)
- Tenure Range (slider: 0-72 months)
- Monthly Charges Range (slider: $18-$119)
- Total Services (dropdown)

---

## Color Palette
```
Primary Blue:    #2E86AB  (Retained)
Primary Red:     #C73E1D  (Churned)
Accent Orange:   #F18F01
Accent Purple:   #A23B72
Background:      #F8F9FA
Card Background: #FFFFFF
Text:            #2C3E50
```

## Navigation
- Page tabs at bottom: "Executive Overview" | "Deep Dive"
- Clear back/forward navigation
- Company logo placeholder (top left)

## Export & Refresh
- Data source: `data/cleaned/Telco-Customer-Churn-Cleaned.csv`
- Auto-refresh: Monthly
- Export format: PDF, PowerPoint
- Scheduled data refresh via Power BI Service
