-- HackerRank: Revising the Select Query II
-- Display American city names with population greater than 120000.

SELECT NAME
FROM CITY
WHERE COUNTRYCODE = 'USA'
AND POPULATION > 120000;
