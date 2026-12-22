-- HackerRank: Revising the Select Query I
-- Display American cities with population greater than 100000.

SELECT *
FROM CITY
WHERE COUNTRYCODE = 'USA'
AND POPULATION > 100000;
