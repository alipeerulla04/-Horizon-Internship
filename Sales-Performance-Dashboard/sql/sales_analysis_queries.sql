/*
=========================================================================
  SALES PERFORMANCE DASHBOARD - SQL QUERIES (20+)
  Step 4: Business intelligence queries for sales analytics
  Database: SQL Server / PostgreSQL / MySQL compatible
=========================================================================
*/

-- ======================================================================
-- SECTION 1: REVENUE ANALYSIS
-- ======================================================================

-- 1.1 Total revenue, profit, and quantity overview
SELECT
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    SUM(Quantity) AS total_quantity,
    COUNT(DISTINCT Order_ID) AS total_orders,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin_pct
FROM superstore_sales;

-- 1.2 Monthly revenue trend
SELECT
    YEAR(Order_Date) AS year,
    MONTH(Order_Date) AS month,
    FORMAT(Order_Date, 'yyyy-MM') AS year_month,
    ROUND(SUM(Sales), 2) AS monthly_sales,
    ROUND(SUM(Profit), 2) AS monthly_profit,
    COUNT(DISTINCT Order_ID) AS order_count
FROM superstore_sales
GROUP BY YEAR(Order_Date), MONTH(Order_Date), FORMAT(Order_Date, 'yyyy-MM')
ORDER BY year, month;

-- 1.3 Year-over-year growth rate
WITH yearly_sales AS (
    SELECT
        YEAR(Order_Date) AS year,
        ROUND(SUM(Sales), 2) AS total_sales
    FROM superstore_sales
    GROUP BY YEAR(Order_Date)
)
SELECT
    year,
    total_sales,
    LAG(total_sales) OVER (ORDER BY year) AS prev_year_sales,
    ROUND((total_sales - LAG(total_sales) OVER (ORDER BY year)) / LAG(total_sales) OVER (ORDER BY year) * 100, 2) AS yoy_growth_pct
FROM yearly_sales
ORDER BY year;

-- 1.4 Average order value (AOV)
SELECT
    ROUND(SUM(Sales) / COUNT(DISTINCT Order_ID), 2) AS avg_order_value,
    ROUND(SUM(Profit) / COUNT(DISTINCT Order_ID), 2) AS avg_profit_per_order
FROM superstore_sales;


-- ======================================================================
-- SECTION 2: PRODUCT ANALYSIS
-- ======================================================================

-- 2.1 Sales by category
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    SUM(Quantity) AS total_quantity,
    ROUND(100.0 * SUM(Sales) / SUM(SUM(Sales)) OVER (), 2) AS sales_share_pct,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin_pct
FROM superstore_sales
GROUP BY Category
ORDER BY total_sales DESC;

-- 2.2 Sales by sub-category
SELECT
    Category,
    Sub_Category,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    SUM(Quantity) AS total_quantity,
    COUNT(DISTINCT Order_ID) AS order_count,
    ROUND(AVG(Discount), 3) AS avg_discount
FROM superstore_sales
GROUP BY Category, Sub_Category
ORDER BY total_sales DESC;

-- 2.3 Top 10 best-selling products
SELECT TOP 10
    Product_Name,
    ROUND(SUM(Sales), 2) AS total_sales,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Profit), 2) AS total_profit,
    COUNT(DISTINCT Order_ID) AS order_count
FROM superstore_sales
GROUP BY Product_Name
ORDER BY total_sales DESC;

-- 2.4 Bottom 10 worst-selling products
SELECT TOP 10
    Product_Name,
    ROUND(SUM(Sales), 2) AS total_sales,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore_sales
GROUP BY Product_Name
HAVING SUM(Sales) > 0
ORDER BY total_sales ASC;

-- 2.5 Products with negative profit (loss-making)
SELECT
    Product_Name,
    Category,
    Sub_Category,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Discount), 3) AS avg_discount
FROM superstore_sales
GROUP BY Product_Name, Category, Sub_Category
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC
LIMIT 10;


-- ======================================================================
-- SECTION 3: REGIONAL ANALYSIS
-- ======================================================================

-- 3.1 Sales by region
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    COUNT(DISTINCT Order_ID) AS order_count,
    ROUND(100.0 * SUM(Sales) / SUM(SUM(Sales)) OVER (), 2) AS sales_share_pct
FROM superstore_sales
GROUP BY Region
ORDER BY total_sales DESC;

-- 3.2 Sales by state (top 10)
SELECT TOP 10
    State,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    COUNT(DISTINCT Order_ID) AS order_count
FROM superstore_sales
GROUP BY State
ORDER BY total_sales DESC;

-- 3.3 Sales by city (top 10)
SELECT TOP 10
    City,
    State,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore_sales
GROUP BY City, State
ORDER BY total_sales DESC;

-- 3.4 Regional profitability comparison
SELECT
    Region,
    Category,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Discount), 3) AS avg_discount,
    ROUND(SUM(Profit) / NULLIF(SUM(Sales), 0) * 100, 2) AS profit_margin_pct
FROM superstore_sales
GROUP BY Region, Category
ORDER BY Region, total_sales DESC;


-- ======================================================================
-- SECTION 4: CUSTOMER ANALYSIS
-- ======================================================================

-- 4.1 Top 10 customers by sales
SELECT TOP 10
    Customer_Name,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    COUNT(DISTINCT Order_ID) AS order_count,
    COUNT(DISTINCT Product_ID) AS unique_products_bought
FROM superstore_sales
GROUP BY Customer_Name
ORDER BY total_sales DESC;

-- 4.2 Sales by customer segment
SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    COUNT(DISTINCT Customer_ID) AS unique_customers,
    ROUND(AVG(Sales), 2) AS avg_sales_per_customer
FROM superstore_sales
GROUP BY Segment
ORDER BY total_sales DESC;

-- 4.3 Customer acquisition by year
SELECT
    YEAR(first_order_date) AS acquisition_year,
    COUNT(*) AS new_customers
FROM (
    SELECT
        Customer_ID,
        MIN(Order_Date) AS first_order_date
    FROM superstore_sales
    GROUP BY Customer_ID
) AS customer_first
GROUP BY YEAR(first_order_date)
ORDER BY acquisition_year;


-- ======================================================================
-- SECTION 5: PROFITABILITY & DISCOUNT ANALYSIS
-- ======================================================================

-- 5.1 Profit margin distribution
SELECT
    CASE
        WHEN Profit_Margin < 0 THEN 'Negative'
        WHEN Profit_Margin BETWEEN 0 AND 10 THEN '0-10%'
        WHEN Profit_Margin BETWEEN 10 AND 20 THEN '10-20%'
        WHEN Profit_Margin BETWEEN 20 AND 50 THEN '20-50%'
        ELSE '50%+'
    END AS margin_category,
    COUNT(*) AS order_count,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM (
    SELECT
        Sales,
        Profit,
        CASE WHEN Sales > 0 THEN (Profit / Sales) * 100 ELSE 0 END AS Profit_Margin
    FROM superstore_sales
) AS margins
GROUP BY
    CASE
        WHEN Profit_Margin < 0 THEN 'Negative'
        WHEN Profit_Margin BETWEEN 0 AND 10 THEN '0-10%'
        WHEN Profit_Margin BETWEEN 10 AND 20 THEN '10-20%'
        WHEN Profit_Margin BETWEEN 20 AND 50 THEN '20-50%'
        ELSE '50%+'
    END
ORDER BY margin_category;

-- 5.2 Impact of discount on profitability
SELECT
    CASE
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount > 0 AND Discount <= 0.1 THEN '0-10%'
        WHEN Discount > 0.1 AND Discount <= 0.3 THEN '10-30%'
        WHEN Discount > 0.3 AND Discount <= 0.5 THEN '30-50%'
        ELSE '50%+'
    END AS discount_range,
    COUNT(*) AS order_count,
    ROUND(AVG(Sales), 2) AS avg_sales,
    ROUND(AVG(Profit), 2) AS avg_profit,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Profit) / NULLIF(AVG(Sales), 0) * 100, 2) AS avg_margin_pct
FROM superstore_sales
GROUP BY
    CASE
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount > 0 AND Discount <= 0.1 THEN '0-10%'
        WHEN Discount > 0.1 AND Discount <= 0.3 THEN '10-30%'
        WHEN Discount > 0.3 AND Discount <= 0.5 THEN '30-50%'
        ELSE '50%+'
    END
ORDER BY total_profit DESC;

-- 5.3 Quarterly profit analysis
SELECT
    YEAR(Order_Date) AS year,
    DATEPART(QUARTER, Order_Date) AS quarter,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    COUNT(DISTINCT Order_ID) AS order_count
FROM superstore_sales
GROUP BY YEAR(Order_Date), DATEPART(QUARTER, Order_Date)
ORDER BY year, quarter;


-- ======================================================================
-- SECTION 6: SHIPPING & OPERATIONS
-- ======================================================================

-- 6.1 Sales by shipping mode
SELECT
    Ship_Mode,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    COUNT(*) AS order_count,
    ROUND(AVG(Shipping_Days), 1) AS avg_shipping_days
FROM superstore_sales
GROUP BY Ship_Mode
ORDER BY total_sales DESC;

-- 6.2 Average shipping time by category
SELECT
    Category,
    ROUND(AVG(Shipping_Days), 1) AS avg_shipping_days,
    ROUND(AVG(Discount), 3) AS avg_discount,
    COUNT(*) AS order_count
FROM superstore_sales
GROUP BY Category
ORDER BY avg_shipping_days DESC;

-- 6.3 Monthly order volume
SELECT
    FORMAT(Order_Date, 'yyyy-MM') AS year_month,
    COUNT(DISTINCT Order_ID) AS order_count,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Quantity), 0) AS total_quantity
FROM superstore_sales
GROUP BY FORMAT(Order_Date, 'yyyy-MM')
ORDER BY year_month;


-- ======================================================================
-- SECTION 7: BUSINESS INSIGHTS & RECOMMENDATIONS
-- ======================================================================

-- 7.1 Seasonality index (monthly sales vs average)
SELECT
    MONTH(Order_Date) AS month_num,
    FORMAT(Order_Date, 'MMM') AS month_name,
    ROUND(AVG(monthly_sales), 2) AS avg_monthly_sales_over_years,
    ROUND(AVG(monthly_sales) / (SELECT AVG(monthly_sales) FROM (
        SELECT MONTH(Order_Date) AS m, SUM(Sales) AS monthly_sales
        FROM superstore_sales GROUP BY YEAR(Order_Date), MONTH(Order_Date)
    ) AS all_months) * 100, 2) AS seasonality_index
FROM (
    SELECT
        YEAR(Order_Date) AS yr,
        MONTH(Order_Date) AS m,
        SUM(Sales) AS monthly_sales
    FROM superstore_sales
    GROUP BY YEAR(Order_Date), MONTH(Order_Date)
) AS sub
GROUP BY MONTH(Order_Date), FORMAT(Order_Date, 'MMM')
ORDER BY month_num;

-- 7.2 Growth opportunities: underperforming categories by region
SELECT
    Region,
    Category,
    ROUND(SUM(Sales), 2) AS total_sales,
    RANK() OVER (PARTITION BY Region ORDER BY SUM(Sales) ASC) AS sales_rank_in_region
FROM superstore_sales
GROUP BY Region, Category
HAVING SUM(Sales) > 0
ORDER BY Region, sales_rank_in_region;

-- 7.3 Executive dashboard summary
SELECT
    COUNT(DISTINCT Order_ID) AS total_orders,
    COUNT(DISTINCT Customer_ID) AS total_customers,
    COUNT(DISTINCT Product_ID) AS total_products,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Sales) / COUNT(DISTINCT Order_ID), 2) AS avg_order_value,
    ROUND(SUM(Profit) / COUNT(DISTINCT Order_ID), 2) AS avg_profit_per_order,
    ROUND(SUM(Profit) / NULLIF(SUM(Sales), 0) * 100, 2) AS overall_margin_pct
FROM superstore_sales;
