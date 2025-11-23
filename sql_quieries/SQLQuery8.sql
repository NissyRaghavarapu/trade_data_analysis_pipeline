SELECT
  CAPACITY,
  SUM(QUANTITY) AS Total_Quantity,
  ROUND(SUM(GRAND_TOTAL),2) AS Total_Value
FROM cleaned_trade_data_final
WHERE CAPACITY IS NOT NULL AND CAPACITY <> ''
GROUP BY CAPACITY
ORDER BY Total_Quantity DESC;












  




