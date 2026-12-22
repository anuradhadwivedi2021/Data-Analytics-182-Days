-- HackerRank: Revising Aggregations - Averages
-- Find the average population of California cities.

SELECT AVG(POPULATION)
FROM CITY
WHERE DISTRICT = 'California';
