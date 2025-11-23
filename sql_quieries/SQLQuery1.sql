SELECT
  YEAR,
  SUM(TOTAL_VALUE_INR)        AS Total_Value_INR,
  SUM(DUTY_PAID_INR)         AS Total_Duty_INR,
  SUM(GRAND_TOTAL)           AS Total_Grand_INR
FROM cleaned_trade_data_final
GROUP BY YEAR
ORDER BY YEAR;

  




