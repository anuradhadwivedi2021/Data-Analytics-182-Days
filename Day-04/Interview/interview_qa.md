# Day 04 - SQL Interview Preparation

## Q1. What is the difference between DDL and DML?

DDL defines or modifies database structures.
DML modifies records stored in database tables.

DDL examples include CREATE, ALTER and DROP.

DML examples include INSERT, UPDATE and DELETE.

## Q2. What is the difference between DELETE, TRUNCATE and DROP?

DELETE removes selected records and supports WHERE.

TRUNCATE removes all rows while retaining the table
structure and resets the identity counter in SQL Server.

DROP removes the table definition and its data.

## Q3. What is the difference between WHERE and HAVING?

WHERE filters individual rows before grouping.

HAVING filters groups after grouping and can directly
apply conditions to aggregate results.

## Q4. What is the difference between PRIMARY KEY and UNIQUE?

A primary key uniquely identifies each record and
does not allow NULL values.

A UNIQUE constraint prevents duplicate key values.

A table can have one primary key and multiple
UNIQUE constraints.

## Q5. What is the difference between BETWEEN and IN?

BETWEEN checks whether a value falls within an
inclusive range.

IN checks whether a value matches any value
in a specified list.

Example:

    WHERE Salary BETWEEN 30000 AND 50000

    WHERE City IN ('Pune', 'Mumbai', 'Delhi')
