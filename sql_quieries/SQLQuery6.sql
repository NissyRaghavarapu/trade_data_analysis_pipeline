SELECT
  YEAR,
  MODEL_NAME,
  MODEL_NUMBER,
  SUM(QUANTITY) AS Total_Quantity,
  ROUND(AVG(UNIT_PRICE_INR), 2) AS Avg_UnitPrice_INR,
  ROUND(AVG(UNIT_PRICE_USD), 4) AS Avg_UnitPrice_USD
FROM cleaned_trade_data_final
GROUP BY YEAR, MODEL_NAME, MODEL_NUMBER
ORDER BY YEAR, Total_Quantity DESC;










  




