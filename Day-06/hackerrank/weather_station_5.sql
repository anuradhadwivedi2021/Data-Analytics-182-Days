-- Problem: Weather Observation Station 5
-- https://www.hackerrank.com/challenges/weather-observation-station-5/problem
-- Find shortest and longest city names.
-- Resolve ties alphabetically.
-- SQL Server solution

SELECT TOP 1 CITY, LEN(CITY)
FROM STATION
ORDER BY LEN(CITY), CITY;

SELECT TOP 1 CITY, LEN(CITY)
FROM STATION
ORDER BY LEN(CITY) DESC, CITY;
