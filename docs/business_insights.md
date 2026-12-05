
# Business Insights and Recommendations

## 1. Executive Summary

Analysis of 96,477 completed, paid orders from 93,357
unique customers identified low repeat purchasing and
substantial customer spending concentration.

Total observed customer expenditure was R$15,422,461.77.

## 2. Customer Retention

### Findings

- Only 3.00% of customers made repeat purchases.
- 90,556 customers purchased only once.
- Average time to a second purchase was 81.20 days
  among observed repeat purchasers.
- Monthly retention was below 1% across cohorts
  containing substantial customer populations.

### Recommendations

- Test targeted post-purchase engagement campaigns.
- Evaluate incentives for a second purchase.
- Experiment with re-engagement campaigns before
  the observed average second-purchase interval.

## 3. Customer Inactivity

### Findings

- 90-day inactivity rate: 99.37%.
- 180-day inactivity rate: 98.82%.
- 365-day inactivity rate: 97.46%.

### Recommendations

- Establish customer inactivity monitoring.
- Test customer reactivation campaigns.
- Evaluate incremental conversion through randomised
  controlled experiments.

## 4. Historical Customer Value

### Findings

- Average historical customer spend: R$165.20.
- Top 10% of customers generated 38.25% of spending.
- Top 20% generated 53.53% of spending.

### Recommendations

- Test targeted retention incentives for high-value
  customers.
- Prioritise incremental profitability rather than
  expenditure alone.
- Evaluate predictive customer lifetime value when
  longer-term data becomes available.

## 5. Database Performance

A partial covering B-tree index reduced mean execution
time by 92.19% across two local benchmark runs.

Targeted indexing should be considered for frequently
executed analytical queries, balancing retrieval
performance against storage and maintenance costs.

## 6. Analytical Limitations

- The dataset represents historical purchasing behaviour.
- Customer observation periods vary.
- Inactivity is a proxy for churn, not confirmed churn.
- Historical spending is not predicted lifetime value.
- Customer expenditure includes freight and does not
  represent company profit or net revenue.
- Conversion funnel analysis is unavailable because
  browsing and abandoned-cart events are absent.
- Associations do not establish causality.
- Recommendations require experimental validation.
- Benchmark results are query-specific and hardware-dependent.
