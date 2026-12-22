-- LeetCode 182: Duplicate Emails
-- Find duplicate email addresses.

SELECT email AS Email
FROM Person
GROUP BY email
HAVING COUNT(*) > 1;
