-- Overall Churn Rate
SELECT
  ROUND(AVG(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100, 2) AS churn_rate_percent
FROM churn_cleaned;

---------------------------------------------------

-- Churn by Contract Type
SELECT
  Contract,
  COUNT(*) AS total_customers,
  SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
  ROUND(AVG(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100, 2) AS churn_rate_percent
FROM churn_cleaned
GROUP BY Contract
ORDER BY churn_rate_percent DESC;

---------------------------------------------------

-- Average Monthly Charges by Churn
SELECT
  Churn,
  ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges
FROM churn_cleaned
GROUP BY Churn;

---------------------------------------------------

-- Tenure vs Churn
SELECT
  Churn,
  ROUND(AVG(Tenure), 1) AS avg_tenure
FROM churn_cleaned
GROUP BY Churn;
