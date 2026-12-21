-- Day 04 | HackerRank SQL
-- Problem: Japanese Cities Names
-- Difficulty: Easy
-- Topic: SELECT and WHERE

-- Question:
-- Retrieve the names of Japanese cities.
-- Japan has the country code JPN.

-- Problem Link:
-- https://www.hackerrank.com/challenges/japanese-cities-name/problem

-- Solution:

SELECT NAME
FROM CITY
WHERE COUNTRYCODE = 'JPN';
