# Fraud Risk Analysis 

## Project Overview
This project analyzes financial transaction data to identify behavioral patterns associated with fraudulent activity and evaluate transaction risk using rule-based fraud indicators.

The analysis follows an end-to-end business intelligence workflow using Python, SQL, Excel, and Power BI to uncover fraud trends, engineer behavioral risk features, and build an interactive dashboard for fraud monitoring and decision-making.

## Tools Used
Python (Pandas, Matplotlib, Seaborn): Data cleaning, exploratory data analysis (EDA), feature engineering, fraud signal creation, and behavioral analysis          
SQL (SQL Server Management Studio): Data modeling, conditional aggregation, fraud segmentation, risk scoring logic, and analytical querying         
Excel: PivotTable analysis, fraud rate calculations, lightweight aggregation, and supporting visualizations                       
Power BI: Interactive dashboards, KPI reporting, behavioral analysis, and fraud risk visualization

## Key Findings
- Fraud is heavily concentrated in TRANSFER and CASH_OUT transaction types
- High-value transactions exhibit significantly higher fraud rates than normal transactions
- Fraudulent transactions frequently involve complete depletion of the sender’s account balance
- Fraud activity is associated with rapid movement of large sums between accounts
- Transactions involving destination accounts with zero starting balance show elevated fraud risk
- Fraudulent transactions display highly consistent behavioral patterns compared to legitimate activity
- Risk scores strongly correlate with fraud likelihood, with higher-risk segments containing a disproportionate share of fraud cases

## Project Workflow
1. Data cleaning, exploratory analysis, and feature engineering performed in Python using Pandas
2. SQL used for fraud aggregation, transaction segmentation, conditional analysis, and rule-based risk score evaluation
3. Excel used for PivotTable analysis, fraud rate calculations, and validation of aggregated metrics
4. Power BI used to build an interactive multi-page dashboard containing KPIs, fraud trends, behavioral analysis, and risk score segmentation

## Business Recommendations
- Implement enhanced monitoring for TRANSFER and CASH_OUT transaction types due to their elevated fraud concentration
- Apply additional verification procedures for high-value transactions to reduce financial exposure
- Flag transactions exhibiting complete origin account depletion as high-risk activity
- Monitor accounts receiving large transfers with zero starting balances to improve fraud detection accuracy
- Use rule-based risk scoring as an initial fraud screening mechanism to prioritize high-risk transactions for investigation
- Continuously monitor behavioral transaction patterns to improve fraud prevention and response strategies

## Dashboads

### Fraud Analysis Overview & Key Metrics
<img width="1258" height="708" alt="image" src="https://github.com/user-attachments/assets/0c240755-77ef-4fff-94fe-0fad6c61d89c" />

### Fraud Behavior Patterns & Transaction Characteristics
<img width="1255" height="711" alt="image" src="https://github.com/user-attachments/assets/268d1b9a-2bbf-4e0f-a644-fd0404b337ff" />

### Fraud Risk Scoring Model & Performance
<img width="1258" height="712" alt="image" src="https://github.com/user-attachments/assets/3ebca10d-3e37-4322-8e8f-1c60e46bc9e6" />
