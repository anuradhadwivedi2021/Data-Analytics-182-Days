-- LeetCode 178: Rank Scores
-- https://leetcode.com/problems/rank-scores/
-- Rank scores from highest to lowest without gaps.
-- MySQL 8+ solution

SELECT score,
DENSE_RANK() OVER (
    ORDER BY score DESC
) AS `rank`
FROM Scores
ORDER BY score DESC;
