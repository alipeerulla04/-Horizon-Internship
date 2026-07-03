# Business Recommendations - Customer Churn Analysis

## Executive Summary
With a 26.5% churn rate (1,869 of 7,043 customers), the company is losing significant monthly recurring revenue. This document outlines data-driven recommendations to reduce churn and improve customer retention.

---

## 1. Why Customers Leave

| Factor | Churn Rate | Impact |
|--------|-----------|--------|
| Month-to-month contract | 42.7% | Highest risk factor |
| No online security | ~38% | Trust/safety concern |
| Fiber optic internet | 41.9% | Possible service quality issues |
| Electronic check payment | 45.3% | Payment friction |
| No tech support | ~38% | Lack of assistance |
| 0-12 months tenure | 47.4% | Early-stage churn |

### Root Causes Identified
1. **Contract Lock-in**: Month-to-month customers have no commitment incentive
2. **Service Quality**: Fiber optic customers churn more than DSL, suggesting reliability issues
3. **Payment Friction**: Electronic check users churn most — likely due to manual payment hassle
4. **Poor Onboarding**: 47% of first-year customers churn
5. **Lack of Engagement**: Customers without tech support, online security, or multiple services leave faster

---

## 2. High-Risk Customer Profile

**Characteristics:**
- Month-to-month contract
- Electronic check payment
- Fiber optic internet
- No dependents
- No online security or tech support
- Tenure < 12 months
- Monthly charges > $70

**Estimated Size:** ~1,200 customers at high risk

---

## 3. Revenue Impact

| Metric | Value |
|--------|-------|
| Churned customers | 1,869 |
| Avg monthly charge (churned) | $74.44 |
| Monthly revenue lost | ~$139,000 |
| Annual revenue lost | ~$1.67 million |
| Avg total charges (churned) | $1,531 |

**Replacement Cost:** Acquiring a new customer costs 5-7x more than retaining an existing one.

---

## 4. Retention Strategy

### Immediate Actions (0-3 months)

**A. Contract Conversion Program**
- Offer 10% discount for switching from month-to-month to annual
- Target: 1,200 month-to-month customers with >6 months tenure
- Expected impact: Reduce churn by 30% in this segment

**B. Payment Method Incentives**
- Offer $5/month discount for switching from electronic check to auto-pay
- Target: 1,300 electronic check users
- Expected impact: Reduce churn by 20%

**C. Senior Citizen Loyalty Program**
- Dedicated support line for senior citizens
- Simplified billing and payment options
- Target: 1,142 senior citizens
- Expected impact: Reduce senior churn from 41.7% to 25%

### Medium-term Actions (3-6 months)

**D. Service Bundling Initiative**
- Bundle internet + security + tech support at 15% discount
- Promote multi-service packages actively
- Expected impact: Increase average services from 3.5 to 5+

**E. First-Year Engagement Program**
- Automated check-in calls at months 1, 3, 6, 9, 12
- Proactive troubleshooting for fiber optic customers
- Expected impact: Reduce first-year churn from 47% to 30%

**F. Fiber Optic Service Improvement**
- Investigate churn causes (speed, outages, pricing)
- Competitor benchmarking
- Technical infrastructure audit

### Long-term Actions (6-12 months)

**G. Predictive Churn Model**
- Build ML model using identified risk factors
- Real-time churn scoring for every customer
- Automated retention offers for high-risk customers

**H. Customer Health Score**
- Create unified score based on: tenure, services, payment method, support tickets, engagement
- Weekly alerts for scores below threshold

---

## 5. Success Metrics

| KPI | Current | Target (12 months) |
|-----|---------|-------------------|
| Overall Churn Rate | 26.5% | <15% |
| Month-to-month Churn | 42.7% | <25% |
| First-year Churn | 47.4% | <30% |
| Senior Citizen Churn | 41.7% | <25% |
| Electronic Check Churn | 45.3% | <25% |
| Avg Services per Customer | 3.5 | 5+ |
| Avg Tenure (months) | 32.4 | 40+ |

---

## 6. Future Improvements

1. **Customer Feedback System**: Post-churn surveys to understand exit reasons
2. **Competitive Analysis**: Benchmark pricing and features against competitors
3. **NPS Tracking**: Implement Net Promoter Score surveys at key touchpoints
4. **Churn Prediction Dashboard**: Real-time Power BI dashboard for retention team
5. **A/B Testing**: Test retention offers and measure effectiveness
6. **Self-Service Portal**: Reduce support friction with self-service options

---

*Report generated as part of Horizon Internship - Customer Churn Analysis Project*
