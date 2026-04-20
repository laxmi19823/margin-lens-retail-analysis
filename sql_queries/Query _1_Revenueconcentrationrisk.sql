--Query 1 — Revenue concentration risk
--Intent:"Identify if top 10 customers drive disproportionate revenue — high concentration = retention risk"
SELECT Customer_Name, ROUND(SUM(Sales), 2) AS Total_Sales
FROM Superstore_clean
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;