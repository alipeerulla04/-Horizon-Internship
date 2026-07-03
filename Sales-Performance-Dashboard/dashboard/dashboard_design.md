# Sales Performance Dashboard - Power BI Dashboard Design

## Overview
A professional 2-page Power BI dashboard for monitoring sales KPIs, identifying trends, and driving data-informed business decisions.

---

## Page 1: Executive Overview

### KPI Cards (Top Row)
| KPI | Value Description |
|-----|------------------|
| Total Sales | $2.3M aggregate revenue |
| Total Profit | $286K total profit |
| Total Orders | 5,009 unique orders |
| Avg Order Value | $459 per order |
| Profit Margin | 12.4% overall margin |
| Monthly Sales Growth | MoM % change |

### Visuals

**1. Monthly Sales Trend (Line Chart)**
- X-axis: Year-Month (2014 to 2017)
- Y-axis: Sales ($)
- Secondary line: Profit ($)
- Highlight peak months with data labels

**2. Sales by Category (Donut Chart)**
- Segments: Technology, Furniture, Office Supplies
- Show percentage share
- Legend with sales values

**3. Sales by Region (Bar Chart)**
- X-axis: Region (West, East, Central, South)
- Y-axis: Total Sales ($)
- Color-coded by region
- Data labels on bars

**4. Monthly Sales vs Previous Year (Column Chart)**
- Clustered columns: Current Year vs Previous Year
- Month on X-axis
- Show YoY growth % as trend line

**5. Top 10 Products (Horizontal Bar Chart)**
- Product names on Y-axis
- Sales on X-axis
- Limit to top 10 for readability

### Slicers (Right Sidebar)
- Year: 2014, 2015, 2016, 2017 (multi-select)
- Region: West, East, Central, South
- Segment: Consumer, Corporate, Home Office
- Category: Technology, Furniture, Office Supplies

---

## Page 2: Deep Dive Analysis

### Visuals

**1. Profit by Category (Tree Map)**
- Blocks by Category
- Size: Total Profit
- Color: Profit Margin intensity

**2. Sub-Category Performance (Stacked Bar)**
- Sub-categories on X-axis
- Stacked by Category
- Show sales and profit side-by-side

**3. Discount Impact Analysis (Scatter Plot)**
- X-axis: Discount %
- Y-axis: Profit Margin %
- Color: Category
- Reference line at 0% profit

**4. Sales by State (Map - if geo enabled)**
- US states colored by sales volume
- Bubble size: Total orders
- Tooltip: City-level breakdown

**5. Customer Segment Analysis (Ribbon Chart)**
- Segments over time (Year)
- Rank by sales contribution
- Show segment trend flow

**6. Shipping Mode Distribution (Pie Chart)**
- Standard Class, Second Class, First Class, Same Day
- Show % of total orders

### Filters (Page Level)
- Date Range (date slider: Jan 2014 - Dec 2017)
- Discount Range (0% to 100%)
- Shipping Mode (multi-select)

---

## Color Palette
```
Primary Blue:    #2E86AB  (Sales)
Primary Purple:  #A23B72  (Profit)
Accent Orange:   #F18F01  (Growth)
Accent Red:      #C73E1D  (Loss/Decline)
Accent Teal:     #47B39C  (Positive)
Background:      #F8F9FA
Card Background: #FFFFFF
Text:            #2C3E50
```

## Navigation
- Page tabs: "Executive Overview" | "Deep Dive"
- Button navigation with icons
- Company branding placeholder

## Data Refresh
- Source: `data/cleaned/Superstore_Cleaned.csv`
- Refresh: Daily via Power BI Service
- Export: PDF, PPTX, Excel
