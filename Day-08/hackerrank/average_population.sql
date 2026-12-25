-- Problem: Average Population of Each Continent
-- https://www.hackerrank.com/challenges/average-population-of-each-continent/problem

SELECT COUNTRY.CONTINENT,
FLOOR(AVG(CAST(CITY.POPULATION AS DECIMAL(20,4))))
FROM CITY
JOIN COUNTRY
ON CITY.COUNTRYCODE = COUNTRY.CODE
GROUP BY COUNTRY.CONTINENT;
