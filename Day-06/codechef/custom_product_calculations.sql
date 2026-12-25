-- Custom SQL Practice
-- Not an official CodeChef problem.
-- Calculate discounted product prices.

SELECT Product_Name, Price,
ROUND(Price * 0.90, 2) AS Discounted_Price
FROM Products;

-- Calculate the total value of each product stock.

SELECT Product_Name,
Price * Quantity AS Stock_Value
FROM Products;
