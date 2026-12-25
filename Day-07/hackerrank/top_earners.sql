-- Problem: Top Earners
-- https://www.hackerrank.com/challenges/earnings-of-employees/problem
-- Find maximum total earnings and the number
-- of employees earning that amount.
-- SQL Server solution

WITH Earnings AS (
    SELECT salary * months AS Total_Earnings
    FROM Employee
),
Ranked AS (
    SELECT Total_Earnings,
    DENSE_RANK() OVER (
        ORDER BY Total_Earnings DESC
    ) AS Earnings_Rank
    FROM Earnings
)
SELECT MAX(Total_Earnings), COUNT(*)
FROM Ranked
WHERE Earnings_Rank = 1;
