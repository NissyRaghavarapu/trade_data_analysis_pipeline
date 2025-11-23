WITH yearly AS (
  SELECT
    YEAR,
    SUM(TOTAL_VALUE_INR) AS Total_Value,
    SUM(DUTY_PAID_INR)   AS Duty_Paid,
    SUM(GRAND_TOTAL)     AS Grand_Total
  FROM cleaned_trade_data_final
  GROUP BY YEAR
)
SELECT
  y.YEAR,
  y.Total_Value,
  LAG(y.Total_Value) OVER (ORDER BY y.YEAR) AS Prev_Total_Value,
  ROUND(
    CASE WHEN LAG(y.Total_Value) OVER (ORDER BY y.YEAR) = 0 THEN NULL
         ELSE ( (y.Total_Value - LAG(y.Total_Value) OVER (ORDER BY y.YEAR)) * 100.0 / LAG(y.Total_Value) OVER (ORDER BY y.YEAR) )
    END, 2) AS YoY_TotalValue_pct,

  y.Duty_Paid,
  LAG(y.Duty_Paid) OVER (ORDER BY y.YEAR) AS Prev_Duty_Paid,
  ROUND(
    CASE WHEN LAG(y.Duty_Paid) OVER (ORDER BY y.YEAR) = 0 THEN NULL
         ELSE ( (y.Duty_Paid - LAG(y.Duty_Paid) OVER (ORDER BY y.YEAR)) * 100.0 / LAG(y.Duty_Paid) OVER (ORDER BY y.YEAR) )
    END, 2) AS YoY_Duty_pct,

  y.Grand_Total,
  LAG(y.Grand_Total) OVER (ORDER BY y.YEAR) AS Prev_Grand,
  ROUND(
    CASE WHEN LAG(y.Grand_Total) OVER (ORDER BY y.YEAR) = 0 THEN NULL
         ELSE ( (y.Grand_Total - LAG(y.Grand_Total) OVER (ORDER BY y.YEAR)) * 100.0 / LAG(y.Grand_Total) OVER (ORDER BY y.YEAR) )
    END, 2) AS YoY_GrandTotal_pct

FROM yearly y
ORDER BY y.YEAR;


  




