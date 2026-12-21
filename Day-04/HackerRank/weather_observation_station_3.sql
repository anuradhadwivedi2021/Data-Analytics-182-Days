-- Day 04 | HackerRank SQL
-- Problem: Weather Observation Station 3
-- Difficulty: Easy
-- Database: IBM Db2
-- Topic: DISTINCT, WHERE and MOD

-- Question:
-- Retrieve unique city names having even IDs.

-- Problem Link:
-- https://www.hackerrank.com/challenges/weather-observation-station-3/problem

-- Solution:

SELECT DISTINCT CITY
FROM STATION
WHERE MOD(ID, 2) = 0;

-- SQL Server alternative:
-- SELECT DISTINCT CITY
-- FROM STATION
-- WHERE ID % 2 = 0;
