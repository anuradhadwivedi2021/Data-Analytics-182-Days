-- LeetCode 1757 | Recyclable and Low Fat Products
-- Both flags must be Y for the product to qualify.
SELECT product_id
FROM Products
WHERE low_fats = 'Y'
  AND recyclable = 'Y';
