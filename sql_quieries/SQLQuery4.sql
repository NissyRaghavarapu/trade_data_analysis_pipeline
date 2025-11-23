;WITH hsn_rank AS (
  SELECT
    HS_CODE,
    SUM(GRAND_TOTAL) AS HS_Total_Value,
    ROW_NUMBER() OVER (ORDER BY SUM(GRAND_TOTAL) DESC) AS rn
  FROM cleaned_trade_data_final
  GROUP BY HS_CODE
)
SELECT
  CASE WHEN rn <= 25 THEN CAST(HS_CODE AS VARCHAR(50)) ELSE 'OTHERS' END AS HSN_Group,
  SUM(HS_Total_Value) AS Group_Value,
  ROUND(SUM(HS_Total_Value) * 100.0 / (SELECT SUM(GRAND_TOTAL) FROM cleaned_trade_data_final), 2) AS Group_Pct
FROM hsn_rank
GROUP BY CASE WHEN rn <= 25 THEN CAST(HS_CODE AS VARCHAR(50)) ELSE 'OTHERS' END
ORDER BY Group_Value DESC;







  




