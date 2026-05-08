USE Fraud;
GO

/*-------------------------------------------------
  Drop tables if they already exist
--------------------------------------------------*/
IF OBJECT_ID('dbo.FraudData', 'U') IS NOT NULL
    DROP TABLE dbo.FraudData;

IF OBJECT_ID('dbo.FraudData_Stage', 'U') IS NOT NULL
    DROP TABLE dbo.FraudData_Stage;
GO

/*-------------------------------------------------
  Final table (typed schema)
--------------------------------------------------*/
CREATE TABLE dbo.FraudData
(
    step INT,
    tran_type NVARCHAR(50),
    amount DECIMAL(18,2),
    nameOrig NVARCHAR(50),
    oldbalanceOrg DECIMAL(18,2),
    newbalanceOrig DECIMAL(18,2),
    nameDest NVARCHAR(50),
    oldbalanceDest DECIMAL(18,2),
    newbalanceDest DECIMAL(18,2),
    isFraud BIT,
    isFlaggedFraud BIT
);
GO

/*-------------------------------------------------
  Staging table (ALL text)
--------------------------------------------------*/
CREATE TABLE dbo.FraudData_Stage
(
    step NVARCHAR(50),
    tran_type NVARCHAR(50),
    amount NVARCHAR(50),
    nameOrig NVARCHAR(50),
    oldbalanceOrg NVARCHAR(50),
    newbalanceOrig NVARCHAR(50),
    nameDest NVARCHAR(50),
    oldbalanceDest NVARCHAR(50),
    newbalanceDest NVARCHAR(50),
    isFraud NVARCHAR(50),
    isFlaggedFraud NVARCHAR(50)
);
GO

/*-------------------------------------------------
  BULK INSERT (fixed + more robust)
--------------------------------------------------*/
BULK INSERT dbo.FraudData_Stage
FROM 'C:\Imports\sql_fraud_cleaned.csv'   -- make sure this path is correct
WITH
(
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',   -- handles Unix line endings
    TABLOCK,
    MAXERRORS = 1000,
    ERRORFILE = 'C:\Imports\fraud_errors.log'
);
GO

/*-------------------------------------------------
  Insert into final table with safe conversions
--------------------------------------------------*/
INSERT INTO dbo.FraudData
(
    step, tran_type, amount, nameOrig,
    oldbalanceOrg, newbalanceOrig,
    nameDest, oldbalanceDest, newbalanceDest,
    isFraud, isFlaggedFraud
)
SELECT
    TRY_CONVERT(INT, step),
    tran_type,
    TRY_CONVERT(DECIMAL(18,2), amount),
    nameOrig,
    TRY_CONVERT(DECIMAL(18,2), oldbalanceOrg),
    TRY_CONVERT(DECIMAL(18,2), newbalanceOrig),
    nameDest,
    TRY_CONVERT(DECIMAL(18,2), oldbalanceDest),
    TRY_CONVERT(DECIMAL(18,2), newbalanceDest),
    TRY_CONVERT(BIT, CAST(isFraud AS FLOAT)),          -- safer
    TRY_CONVERT(BIT, CAST(isFlaggedFraud AS FLOAT))    -- safer
FROM dbo.FraudData_Stage;
GO

/*-------------------------------------------------
  Sanity check
--------------------------------------------------*/
SELECT COUNT(*) AS RowsLoaded FROM dbo.FraudData;
SELECT TOP 10 * FROM dbo.FraudData;
GO