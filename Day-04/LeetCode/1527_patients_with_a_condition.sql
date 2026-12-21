-- Day 04 | LeetCode SQL
-- Problem 1527: Patients With a Condition
-- Difficulty: Easy
-- Database: MySQL
-- Topic: LIKE and OR

-- Question:
-- Find patients having a condition code
-- that starts with DIAB1.

-- Problem Link:
-- https://leetcode.com/problems/patients-with-a-condition/

-- Solution:

SELECT patient_id, patient_name, conditions
FROM Patients
WHERE conditions LIKE 'DIAB1%'
OR conditions LIKE '% DIAB1%';
