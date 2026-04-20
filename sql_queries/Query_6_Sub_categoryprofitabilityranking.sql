--Query 6 — Sub-category profitability ranking
--Intent: "Identify which sub-categories to prioritize vs phase out based on margin
SELECT Sub_Category, ROUND(SUM(Sales),2) AS Sales,
ROUND(SUM(Profit),2) AS Profit,
ROUND(SUM(Profit)*100.0/SUM(Sales),2) AS Margin_Pct
FROM Superstore_clean
GROUP BY Sub_Category
ORDER BY Margin_Pct DESC;
