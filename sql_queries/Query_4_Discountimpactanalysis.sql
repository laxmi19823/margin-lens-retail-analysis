--Query 4 — Discount impact analysis
--Intent: "Quantify how deeply discounting destroys profit — shows pricing discipline problem"
SELECT CASE
  WHEN Discount = 0 THEN 'No discount'
  WHEN Discount <= 0.2 THEN 'Low (0–20%)'
  WHEN Discount <= 0.4 THEN 'Medium (20–40%)'
  ELSE 'High (40%+)'
END AS Discount_Band,
ROUND(AVG(Profit), 2) AS Avg_Profit,
COUNT(*) AS Orders
FROM Superstore_clean
GROUP BY Discount_Band;
