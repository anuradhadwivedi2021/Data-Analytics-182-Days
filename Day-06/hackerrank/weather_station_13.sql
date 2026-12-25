-- Problem: Weather Observation Station 13
-- https://www.hackerrank.com/challenges/weather-observation-station-13/problem
-- Calculate the sum of northern latitudes between
-- 38.7880 and 137.2345, truncated to four decimals.
-- SQL Server solution

SELECT CAST(
    ROUND(SUM(LAT_N), 4, 1)
    AS DECIMAL(20,4)
)
FROM STATION
WHERE LAT_N > 38.7880
AND LAT_N < 137.2345;
