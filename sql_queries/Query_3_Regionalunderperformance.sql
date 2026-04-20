--Query 3 — Regional underperformance
--Intent: "Compare regional profitability — flag regions where sales are high but margin is thin"
SELECT Region, ROUND(SUM(Sales), 2) AS Revenue, ROUND(SUM(Profit), 2) AS Profit,
ROUND(SUM(Profit)*100.0/SUM(Sales), 2) AS Margin_Pct
FROM Superstore_clean
GROUP BY Region
ORDER BY Margin_Pct ASC;
