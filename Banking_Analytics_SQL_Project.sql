
-- =====================================================
-- PROJECT: BANKING ANALYTICS SQL PROJECT
-- DATABASE: banking_analytics
-- TOOL: MySQL Workbench
-- =====================================================

-- SECTION 1: DATABASE SETUP

CREATE DATABASE IF NOT EXISTS banking_analytics;

USE banking_analytics;

-- SECTION 2: DATABASE TABLES

SHOW TABLES;

-- SECTION 3: CUSTOMER ANALYSIS

-- Q1. Total number of customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- Q2. Customers by city
SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;

-- SECTION 4: ACCOUNT ANALYSIS

-- Q3. Total accounts by account type
SELECT
    account_type,
    COUNT(*) AS total_accounts
FROM accounts
GROUP BY account_type;

-- Q4. Total balance by account type
SELECT
    account_type,
    SUM(balance) AS total_balance
FROM accounts
GROUP BY account_type
ORDER BY total_balance DESC;

-- SECTION 5: LOAN ANALYSIS

-- Q5. Total loan amount by loan type
SELECT
    loan_type,
    SUM(loan_amount) AS total_loan_amount
FROM loans
GROUP BY loan_type
ORDER BY total_loan_amount DESC;

-- Q6. Number of loans by status
SELECT
    loan_status,
    COUNT(*) AS total_loans
FROM loans
GROUP BY loan_status;

-- SECTION 6: TRANSACTION ANALYSIS

-- Q7. Total transaction amount
SELECT
    SUM(amount) AS total_transaction_amount
FROM transactions;

-- Q8. Monthly transaction analysis
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY transaction_month;
