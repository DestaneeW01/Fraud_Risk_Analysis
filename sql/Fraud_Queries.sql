USE Fraud

-- Get total transactions
-- Get the count of fraud
-- Get the rate of fraud

SELECT 
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END) AS fraud_count,
    AVG(CAST(isFraud AS FLOAT)) AS fraud_rate
FROM dbo.FraudData

-- For each transaction type, how many total transactions are there, 
-- how many are fraudulent, and what percentage of transactions are fraud? 
-- Sort results from highest fraud rate to lowest.

SELECT 
    tran_type,
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END) AS fraud_count,
    AVG(CAST(isFraud AS FLOAT)) AS fraud_rate
FROM dbo.FraudData
GROUP BY tran_type
ORDER BY fraud_rate DESC;

-- Which transaction types have at least one fraudulent transaction? 
-- Return only those types and the number of fraud cases for each.

SELECT 
    tran_type,
    SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END) AS fraud_count
FROM dbo.FraudData
GROUP BY tran_type 
HAVING SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END) > 0

-- Compare fraud rates between high-value transactions and normal transactions.

SELECT
    CASE
        WHEN amount > 200000 THEN 'High Value'
        ELSE 'Normal'
    END AS category,
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END) AS fraud_count,
    AVG(CAST(isFraud AS FLOAT)) AS fraud_rate
FROM dbo.FraudData
GROUP BY 
    CASE
        WHEN amount > 200000 THEN 'High Value'
        ELSE 'Normal'
    END

-- For each transaction, calculate how much money was removed from the origin 
-- account and how much was added to the destination account. 
-- Then compare the average of these values between fraud and non-fraud transactions.

SELECT 
    CASE 
        WHEN isFraud = 1 THEN 'Fraud'
        ELSE 'Non-Fraud'
    END AS transaction_type,
    AVG(oldbalanceOrg - newbalanceOrig) AS avg_diff_org,
    AVG(newbalanceDest - oldbalanceDest) AS avg_diff_dest
FROM dbo.FraudData
GROUP BY isFraud

-- What percentage of fraudulent transactions result in the origin account 
-- being completely drained (i.e., new balance = 0)?

SELECT 
    SUM(CASE WHEN newbalanceOrig = 0 THEN 1 ELSE 0 END) * 1.0
    / COUNT(*) AS pct_drained
FROM dbo.FraudData
WHERE isFraud = 1;

-- Among fraudulent transactions, what percentage involve destination accounts 
-- that had a starting balance of zero?

SELECT 
    SUM(CASE WHEN oldbalanceDest = 0 THEN 1 ELSE 0 END) * 1.0
    / COUNT(*) AS pct_dest_zero
FROM dbo.FraudData
WHERE isFraud = 1;

-- Create a risk score for each transaction

SELECT 
    *,
    (
        CASE 
            WHEN tran_type IN ('TRANSFER', 'CASH_OUT') THEN 1 
            ELSE 0 
        END
        
        +
        
        CASE 
            WHEN newbalanceOrig = 0 THEN 2 
            ELSE 0 
        END
        
        +
        
        CASE 
            WHEN oldbalanceDest = 0 THEN 1 
            ELSE 0 
        END
        
        +
        
        CASE 
            WHEN amount > 200000 THEN 1 
            ELSE 0 
        END
    ) AS risk_score
FROM dbo.FraudData;

-- Evaluate Risk Score

SELECT 
    risk_score,
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END) AS fraud_count,
    AVG(CAST(isFraud AS FLOAT)) AS fraud_rate
FROM
(
    SELECT 
        *,
        
        (
            CASE WHEN tran_type IN ('TRANSFER', 'CASH_OUT') THEN 1 ELSE 0 END +
            CASE WHEN newbalanceOrig = 0 THEN 2 ELSE 0 END +
            CASE WHEN oldbalanceDest = 0 THEN 1 ELSE 0 END +
            CASE WHEN amount > 200000 THEN 1 ELSE 0 END
        ) AS risk_score
        
    FROM dbo.FraudData
) t
GROUP BY risk_score
ORDER BY risk_score ASC;