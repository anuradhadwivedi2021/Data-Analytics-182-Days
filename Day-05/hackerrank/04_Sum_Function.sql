-- HackerRank: Revising Aggregations - The Sum Function
-- Find the total population of California cities.

SELECT SUM(POPULATION)
FROM CITY
WHERE DISTRICT = 'California';
