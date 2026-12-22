-- LeetCode 596: Classes With at Least 5 Students
-- Find classes having at least five students.

SELECT class
FROM Courses
GROUP BY class
HAVING COUNT(*) >= 5;
