# Day 04 - SQL Revision Notes

Date - 21 December 2026

## SQL Basics

### DDL - Data Definition Language

Used to define and modify database structures.

- CREATE - Creates database objects
- ALTER - Modifies existing structures
- DROP - Removes database objects
- TRUNCATE - Removes all records from a table

### DML - Data Manipulation Language

Used to modify records stored in tables.

- INSERT - Adds records
- UPDATE - Modifies records
- DELETE - Removes records
- MERGE - Performs conditional data modifications

### DQL - Data Query Language

SELECT retrieves data from database tables.

## SQL Constraints

- PRIMARY KEY - Uniquely identifies each row
- FOREIGN KEY - Establishes relationships
- NOT NULL - Prevents NULL values
- UNIQUE - Restricts duplicate values
- CHECK - Validates a condition
- DEFAULT - Supplies a default value when omitted

## MERGE

MERGE compares source and target data and applies
the specified insert, update or delete operations.

## Chapter 10 - SQL Operators

### Arithmetic Operators

- Addition (+)
- Subtraction (-)
- Multiplication (*)
- Division (/)
- Modulus (%)

### Comparison Operators

- Equal (=)
- Not equal (<>)
- Greater than (>)
- Less than (<)
- Greater than or equal (>=)
- Less than or equal (<=)

### Logical Operators

- AND - Requires all conditions to be true
- OR - Requires at least one true condition
- NOT - Negates a condition

### Special Operators

- BETWEEN - Checks an inclusive range
- IN - Matches values from a list
- LIKE - Matches a text pattern
- IS NULL - Checks for missing values
- IS NOT NULL - Checks for non-NULL values

### Wildcards

- % matches zero or more characters
- _ matches exactly one character

## Chapter 11 - SQL Clauses

- SELECT - Specifies output columns
- FROM - Specifies the data source
- WHERE - Filters rows
- DISTINCT - Removes duplicate output rows
- ORDER BY - Sorts results
- TOP - Limits output rows in SQL Server

## Additional Learning

- MOD() in IBM Db2
- CHAR_LENGTH() in MySQL
- Column aliases using AS
- Ascending and descending sorting

## Coding Practice

| Platform | Questions |
|----------|-----------|
| SSMS | 28 |
| HackerRank | 2 |
| LeetCode | 2 |
| CodeChef | 1 |

Total practice questions - 33
