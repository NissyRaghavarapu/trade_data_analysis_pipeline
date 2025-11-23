WITH supplier_span AS (
  SELECT
    IEC,
    MIN(YEAR) AS First_Year,
    MAX(YEAR) AS Last_Year,
    COUNT(*) AS Tx_Count
  FROM cleaned_trade_data_final
  GROUP BY IEC
)
SELECT
  IEC,
  First_Year,
  Last_Year,
  Tx_Count,
  CASE
    WHEN First_Year = 2025 AND Last_Year = 2025 THEN 'New in 2025'
    WHEN First_Year < 2025 AND Last_Year = 2025 THEN 'Active & Long-Term'
    WHEN Last_Year < 2025 THEN 'Churned / Not Active in 2025'
    ELSE 'Other'
  END AS Supplier_Status
FROM supplier_span
ORDER BY Supplier_Status, Tx_Count DESC;








  




