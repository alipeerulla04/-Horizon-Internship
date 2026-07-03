/*
=========================================================================
  CUSTOMER CHURN ANALYSIS - SQL QUERIES (20+)
  Step 4: Business intelligence queries for customer retention insights
  Database: SQL Server / PostgreSQL / MySQL compatible
=========================================================================
*/

-- ======================================================================
-- SECTION 1: CUSTOMER STATISTICS
-- ======================================================================

-- 1.1 Total customer count
SELECT COUNT(*) AS total_customers
FROM customer_churn;

-- 1.2 Churn distribution
SELECT
    Churn,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM customer_churn
GROUP BY Churn;

-- 1.3 Churn by gender
SELECT
    gender,
    Churn,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY gender), 2) AS churn_rate
FROM customer_churn
GROUP BY gender, Churn
ORDER BY gender, Churn;

-- 1.4 Churn by senior citizen status
SELECT
    SeniorCitizen,
    Churn,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY SeniorCitizen), 2) AS churn_rate
FROM customer_churn
GROUP BY SeniorCitizen, Churn
ORDER BY SeniorCitizen, Churn;


-- ======================================================================
-- SECTION 2: REVENUE & MONTHLY CHARGES ANALYSIS
-- ======================================================================

-- 2.1 Average monthly charges by churn status
SELECT
    Churn,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges,
    ROUND(AVG(TotalCharges), 2) AS avg_total_charges,
    COUNT(*) AS customer_count
FROM customer_churn
GROUP BY Churn;

-- 2.2 Total revenue lost due to churn
SELECT
    ROUND(SUM(MonthlyCharges), 2) AS total_monthly_revenue_lost,
    ROUND(SUM(TotalCharges), 2) AS total_revenue_lost,
    COUNT(*) AS churned_customers
FROM customer_churn
WHERE Churn = 'Yes';

-- 2.3 Average revenue per user (ARPU) by contract type
SELECT
    Contract,
    ROUND(AVG(MonthlyCharges), 2) AS avg_revenue_per_user,
    COUNT(*) AS customer_count
FROM customer_churn
GROUP BY Contract
ORDER BY avg_revenue_per_user DESC;

-- 2.4 Monthly charges distribution - churned vs retained
SELECT
    Churn,
    ROUND(MIN(MonthlyCharges), 2) AS min_charge,
    ROUND(AVG(MonthlyCharges), 2) AS avg_charge,
    ROUND(MAX(MonthlyCharges), 2) AS max_charge,
    ROUND(STDEV(MonthlyCharges), 2) AS std_dev_charge
FROM customer_churn
GROUP BY Churn;


-- ======================================================================
-- SECTION 3: CONTRACT & PAYMENT ANALYSIS
-- ======================================================================

-- 3.1 Customer distribution by contract type
SELECT
    Contract,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM customer_churn
GROUP BY Contract
ORDER BY customer_count DESC;

-- 3.2 Churn rate by contract type
SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customer_churn
GROUP BY Contract
ORDER BY churn_rate DESC;

-- 3.3 Churn rate by payment method
SELECT
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customer_churn
GROUP BY PaymentMethod
ORDER BY churn_rate DESC;

-- 3.4 Paperless billing impact on churn
SELECT
    PaperlessBilling,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customer_churn
GROUP BY PaperlessBilling;


-- ======================================================================
-- SECTION 4: TENURE & SERVICE ANALYSIS
-- ======================================================================

-- 4.1 Average tenure by churn status
SELECT
    Churn,
    ROUND(AVG(tenure), 2) AS avg_tenure_months,
    MIN(tenure) AS min_tenure,
    MAX(tenure) AS max_tenure
FROM customer_churn
GROUP BY Churn;

-- 4.2 Churn by tenure group
SELECT
    TenureGroup,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customer_churn
GROUP BY TenureGroup
ORDER BY churn_rate DESC;

-- 4.3 Churn by internet service type
SELECT
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customer_churn
GROUP BY InternetService
ORDER BY churn_rate DESC;

-- 4.4 Impact of tech support on churn
SELECT
    TechSupport,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customer_churn
GROUP BY TechSupport
ORDER BY churn_rate DESC;

-- 4.5 Impact of online security on churn
SELECT
    OnlineSecurity,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customer_churn
GROUP BY OnlineSecurity
ORDER BY churn_rate DESC;

-- 4.6 Number of services vs churn
SELECT
    TotalServices,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customer_churn
GROUP BY TotalServices
ORDER BY TotalServices;


-- ======================================================================
-- SECTION 5: HIGH-VALUE INSIGHTS
-- ======================================================================

-- 5.1 High-risk customer profile (month-to-month, no dependents, fiber optic)
SELECT
    COUNT(*) AS high_risk_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customer_churn
WHERE Contract = 'Month-to-month'
  AND Dependents = 'No'
  AND InternetService = 'Fiber optic';

-- 5.2 Retention success profile (2-year contract, auto-pay)
SELECT
    COUNT(*) AS retained_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customer_churn
WHERE Contract = 'Two year'
  AND PaymentMethod IN ('Bank transfer (automatic)', 'Credit card (automatic)');

-- 5.3 Revenue at risk: churned customers with high monthly charges
SELECT
    COUNT(*) AS high_value_churned,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge,
    ROUND(SUM(MonthlyCharges), 2) AS total_monthly_revenue_at_risk
FROM customer_churn
WHERE Churn = 'Yes' AND MonthlyCharges > 70;

-- 5.4 Most profitable customer segments (lowest churn)
SELECT
    Contract,
    InternetService,
    PaymentMethod,
    COUNT(*) AS total_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customer_churn
GROUP BY Contract, InternetService, PaymentMethod
HAVING COUNT(*) > 50
ORDER BY churn_rate ASC
LIMIT 10;

-- 5.5 Churn by partner and dependents combination
SELECT
    Partner,
    Dependents,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customer_churn
GROUP BY Partner, Dependents
ORDER BY churn_rate DESC;

-- 5.6 Charge category analysis
SELECT
    ChargeCategory,
    COUNT(*) AS total_customers,
    ROUND(AVG(MonthlyCharges), 2) AS avg_charge,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customer_churn
GROUP BY ChargeCategory
ORDER BY churn_rate DESC;


-- ======================================================================
-- SECTION 6: BUSINESS RECOMMENDATION QUERIES
-- ======================================================================

-- 6.1 Customers to target for contract upgrade (month-to-month with >12 months tenure)
SELECT
    customerID,
    tenure,
    MonthlyCharges,
    Contract,
    PaymentMethod
FROM customer_churn
WHERE Contract = 'Month-to-month'
  AND tenure > 12
  AND Churn = 'No'
ORDER BY MonthlyCharges DESC;

-- 6.2 Recently churned high-value customers (for win-back campaigns)
SELECT
    customerID,
    tenure,
    MonthlyCharges,
    TotalCharges,
    InternetService,
    Contract
FROM customer_churn
WHERE Churn = 'Yes'
  AND tenure < 12
  AND MonthlyCharges > 50
ORDER BY MonthlyCharges DESC;

-- 6.3 Customers likely to churn (risk scoring criteria)
SELECT
    customerID,
    tenure,
    MonthlyCharges,
    Contract,
    PaperlessBilling,
    PaymentMethod,
    CASE
        WHEN Contract = 'Month-to-month' THEN 3
        WHEN Contract = 'One year' THEN 2
        ELSE 1
    END +
    CASE
        WHEN PaymentMethod = 'Electronic check' THEN 2
        ELSE 0
    END +
    CASE
        WHEN PaperlessBilling = 'Yes' THEN 1
        ELSE 0
    END +
    CASE
        WHEN tenure < 12 THEN 2
        WHEN tenure < 24 THEN 1
        ELSE 0
    END AS churn_risk_score
FROM customer_churn
WHERE Churn = 'No'
ORDER BY churn_risk_score DESC
LIMIT 20;

-- 6.4 Summary dashboard query
SELECT
    COUNT(*) AS total_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge,
    ROUND(AVG(TotalCharges), 2) AS avg_total_charge,
    ROUND(AVG(tenure), 2) AS avg_tenure_months
FROM customer_churn;

-- 6.5 Total customers by internet service and churn (for stacked bar chart)
SELECT
    InternetService,
    Churn,
    COUNT(*) AS customer_count
FROM customer_churn
GROUP BY InternetService, Churn
ORDER BY InternetService, Churn;
