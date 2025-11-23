SELECT TOP 25
  HS_CODE,
  SUM(GRAND_TOTAL) AS HS_Total_Value,
  ROUND(SUM(GRAND_TOTAL) * 100.0 / (SELECT SUM(GRAND_TOTAL) FROM cleaned_trade_data_final), 2) AS Pct_Contribution
FROM cleaned_trade_data_final
GROUP BY HS_CODE
ORDER BY HS_Total_Value DESC;






  




