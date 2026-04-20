--Query 7 — Shipping mode efficiency
--Intent: "Check if premium shipping modes correlate with higher-value, profitable orders"
SELECT Ship_Mode, COUNT(*) AS Orders, ROUND(AVG(Sales),2) AS Avg_Order_Value,
ROUND(SUM(Profit),2) AS Total_Profit
FROM Superstore_clean
GROUP BY Ship_Mode
ORDER BY Total_Profit DESC;
