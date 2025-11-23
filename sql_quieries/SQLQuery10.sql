SELECT
  *,
  ROUND(DUTY_PAID_INR * 100.0 / NULLIF(TOTAL_VALUE_INR,0), 2) AS Duty_Pct_of_Value,
  CASE
    WHEN DUTY_PAID_INR * 1.0 / NULLIF(TOTAL_VALUE_INR,0) > 0.5 THEN 'High (>50%)'
    WHEN DUTY_PAID_INR * 1.0 / NULLIF(TOTAL_VALUE_INR,0) BETWEEN 0.25 AND 0.5 THEN 'Elevated (25-50%)'
    WHEN DUTY_PAID_INR * 1.0 / NULLIF(TOTAL_VALUE_INR,0) < 0.01 THEN 'Very Low (<1%)'
    ELSE 'Normal'
  END AS Duty_Flag
FROM cleaned_trade_data_final
ORDER BY Duty_Pct_of_Value DESC;














  




