-- User Defined Scalar Function

CREATE OR ALTER FUNCTION dbo.CalculateBonus
(
    @Salary DECIMAL(12,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN @Salary * 0.10;
END;
GO

SELECT dbo.CalculateBonus(35000) AS Bonus;
GO

-- User Defined Table Valued Function

CREATE OR ALTER FUNCTION dbo.SalaryDetails
(
    @Salary DECIMAL(12,2)
)
RETURNS TABLE
AS
RETURN
(
    SELECT @Salary AS Monthly_Salary,
           @Salary * 12 AS Annual_Salary
);
GO

SELECT * FROM dbo.SalaryDetails(35000);
