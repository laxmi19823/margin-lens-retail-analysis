--Query 5 — Category Contribution to Total Revenue
--Intent:"Identify which product categories drive the majority of revenue so the business can prioritize inventory and marketing.”

SELECT 
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Sales) * 100.0 / (SELECT SUM(Sales) FROM Superstore_clean), 2) AS Contribution_pct
FROM Superstore_clean
GROUP BY Category
ORDER BY Total_Sales DESC;