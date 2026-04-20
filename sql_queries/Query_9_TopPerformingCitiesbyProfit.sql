--Query 9 — Top Performing Cities by Profit
--Intent:“Identify cities generating the highest profit to guide expansion and sales focus.”

SELECT 
    City,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Superstore_clean
GROUP BY City
ORDER BY Total_Profit DESC
LIMIT 10;