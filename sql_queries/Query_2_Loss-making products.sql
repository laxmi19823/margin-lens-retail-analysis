--Query 2 — Loss-making products
--Intent: "Detect products destroying margin — candidates for discontinuation or repricing"
SELECT Product_Name, ROUND(SUM(Profit), 2) AS Total_Profit
FROM Superstore_clean
GROUP BY Product_Name
ORDER BY Total_Profit ASC
LIMIT 10;
