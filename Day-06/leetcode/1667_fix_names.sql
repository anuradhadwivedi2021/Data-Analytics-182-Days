-- LeetCode 1667: Fix Names in a Table
-- https://leetcode.com/problems/fix-names-in-a-table/
-- Capitalize the first character of each name.
-- Convert remaining characters to lowercase.
-- MySQL solution

SELECT user_id,
CONCAT(
    UPPER(LEFT(name, 1)),
    LOWER(SUBSTRING(name, 2))
) AS name
FROM Users
ORDER BY user_id;
