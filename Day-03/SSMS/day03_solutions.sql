-- ============================================
-- 182 DAYS SQL LEARNING JOURNEY
-- Author: Anuradha Dwivedi
-- Day: 03
-- Date: 19 December 2026
-- Platform: SQL Server Management Studio
-- Total Questions: 15
-- Topic: Database Commands and Basic Queries
-- ============================================


-- Q1. Display all available databases.

SELECT name
FROM sys.databases;


-- Q2. Display the current database name.

SELECT DB_NAME() AS CurrentDatabase;


-- Q3. Display the database ID of PlacementDB.

SELECT DB_ID('PlacementDB') AS DatabaseID;


-- Q4. Display databases in alphabetical order.

SELECT name
FROM sys.databases
ORDER BY name ASC;


-- Q5. Display database names starting with P.

SELECT name
FROM sys.databases
WHERE name LIKE 'P%';


-- Q6. Create a practice database.
-- Run separately only if required.

-- CREATE DATABASE AnuDay03Demo;
-- GO


-- Q7. Select the practice database.
-- Run after creating the demo database.

-- USE AnuDay03Demo;
-- GO

-- SELECT DB_NAME() AS CurrentDatabase;


-- Q8. Switch to PlacementDB.

USE PlacementDB;
GO

SELECT DB_NAME() AS CurrentDatabase;


-- Q9. Display all employee records.

SELECT *
FROM dbo.Employees;


-- Q10. Display employee names and salaries.

SELECT Name, Salary
FROM dbo.Employees;


-- Q11. Display employees belonging to Pune.

SELECT *
FROM dbo.Employees
WHERE City = 'Pune';


-- Q12. Display employees earning above 40000.

SELECT *
FROM dbo.Employees
WHERE Salary > 40000;


-- Q13. Display unique department names.

SELECT DISTINCT Department
FROM dbo.Employees;


-- Q14. Display employees by descending salary.

SELECT Name, Salary
FROM dbo.Employees
ORDER BY Salary DESC;


-- Q15. Write a DROP DATABASE statement.
-- Educational example only. Do not execute.

-- USE master;
-- GO

-- DROP DATABASE AnuDay03Demo;


-- ============================================
-- TOPICS COVERED
-- ============================================
-- 01. CREATE DATABASE
-- 02. USE DATABASE
-- 03. DROP DATABASE
-- 04. DB_NAME()
-- 05. DB_ID()
-- 06. SYS.DATABASES
-- 07. SELECT
-- 08. WHERE
-- 09. LIKE
-- 10. DISTINCT
-- 11. ORDER BY
-- 12. ASC and DESC
-- ============================================
