-- LeetCode 175: Combine Two Tables
-- https://leetcode.com/problems/combine-two-tables/

SELECT P.firstName, P.lastName,
A.city, A.state
FROM Person P
LEFT JOIN Address A
ON P.personId = A.personId;
