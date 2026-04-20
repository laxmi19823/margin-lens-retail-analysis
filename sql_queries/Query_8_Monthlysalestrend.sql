--Query 8 — Monthly sales trend
--Intent: "Detect seasonality peaks — useful for inventory and staffing planning"
SELECT SUBSTR(Order_Date, 1, 7) AS Month, ROUND(SUM(Sales),2) AS Monthly_Sales
FROM Superstore_clean
GROUP BY Month
ORDER BY Month;
