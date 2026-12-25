-- Custom SQL Practice
-- Not an official CodeChef problem.

-- Q1. Display customer names and order amounts.

SELECT C.Customer_Name, O.Amount
FROM Customers C
JOIN Orders O
ON C.Customer_ID = O.Customer_ID;

-- Q2. Find customers who have never placed an order.

SELECT C.Customer_Name
FROM Customers C
LEFT JOIN Orders O
ON C.Customer_ID = O.Customer_ID
WHERE O.Order_ID IS NULL;

-- Q3. Calculate total purchase amount for every customer.

SELECT C.Customer_Name,
COALESCE(SUM(O.Amount), 0) AS Total_Purchase
FROM Customers C
LEFT JOIN Orders O
ON C.Customer_ID = O.Customer_ID
GROUP BY C.Customer_ID, C.Customer_Name;
