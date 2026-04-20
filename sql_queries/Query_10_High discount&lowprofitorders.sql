--Query 10 — High discount, low profit orders (problem orders)
--Intent: "Pinpoint specific transactions where large discounts caused losses — actionable audit list"
SELECT Order_ID, Customer_Name, Product_Name, Discount, ROUND(Profit,2) AS Profit
FROM Superstore_clean
WHERE Discount > 0.3 AND Profit < 0
ORDER BY Profit ASC
LIMIT 20;
