create database banking_analytics;
use banking_analytics;
SHOW DATABASES;
show tables;
select count(*) from accounts;
select count(*) from customers;
select count(*) from loans;
select count(*) from transactions;
SELECT *
FROM customers
LIMIT 10;

DESCRIBE customers;
DESCRIBE accounts;
DESCRIBE loans;
DESCRIBE transactions;





SELECT customer_id, COUNT(*) AS total
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT account_id, COUNT(*) AS total
FROM accounts
GROUP BY account_id
HAVING COUNT(*) > 1;


SELECT loan_id, COUNT(*) AS total
FROM loans
GROUP BY loan_id
HAVING COUNT(*) > 1;


SELECT transaction_id, COUNT(*) AS total
FROM transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;


SELECT
    SUM(customer_id IS NULL) AS null_customer_ids
FROM customers;



ALTER TABLE customers
ADD PRIMARY KEY (customer_id);

ALTER TABLE accounts
ADD PRIMARY KEY (account_id);

ALTER TABLE loans
ADD PRIMARY KEY (loan_id);

ALTER TABLE transactions
ADD PRIMARY KEY (transaction_id);

SHOW KEYS FROM customers
WHERE Key_name = 'PRIMARY';

SHOW KEYS FROM accounts
WHERE Key_name = 'PRIMARY';

SHOW KEYS FROM loans
WHERE Key_name = 'PRIMARY';

SHOW KEYS FROM transactions
WHERE Key_name = 'PRIMARY';

ALTER TABLE accounts
ADD CONSTRAINT fk_accounts_customers
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);
ALTER TABLE loans
ADD CONSTRAINT fk_loans_customers
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);
ALTER TABLE transactions
ADD CONSTRAINT fk_transactions_accounts
FOREIGN KEY (account_id)
REFERENCES accounts(account_id);
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'banking_analytics'
AND REFERENCED_TABLE_NAME IS NOT NULL;


select * from customers limit 5;
select * from accounts limit 5;
select * from loans limit 5;
select * from transactions limit 5;
select city,count(customer_id) from customers group by city order by count(customer_id) desc;
select city,round(avg(annual_income),2)  as average_income from customers group by city order by avg(annual_income) desc;
select account_type, round(sum(balance),2) as total_balance from accounts group by account_type order by total_balance desc;
select account_type, sum(balance) as total_balance from accounts group by account_type having total_balance >50000000;  
SELECT
    customer_id,
    COUNT(account_id) AS total_accounts
FROM accounts
GROUP BY customer_id
HAVING total_accounts>1
ORDER BY total_accounts DESC;
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.city,
    a.account_type,
    a.balance
FROM customers c
inner JOIN accounts a
ON c.customer_id=a.customer_id;


SELECT COUNT(*) AS customers_without_accounts
FROM customers c
LEFT JOIN accounts a
    ON c.customer_id = a.customer_id
WHERE a.account_id IS NULL;

SELECT
    c.customer_id,
    c.first_name,
    c.city,
    a.account_type
FROM customers c
LEFT JOIN accounts a
    ON c.customer_id = a.customer_id;
    
select * from accounts;
select * from customers;    
SELECT
    c.customer_id,
    c.first_name,
    a.account_id,
    a.account_type
FROM customers c
RIGHT JOIN accounts a
    ON c.customer_id = a.customer_id;
    
    
select count(a.account_id) from accounts a
left join customers c
on   a.customer_id=c.customer_id
where c.customer_id is null;


select c.customer_id, c.first_name ,count(a.account_id) from accounts a
left join customers c on a.customer_id=c.customer_id
group by  c.customer_id, c.first_name order by count(a.account_id) desc;

select c.customer_id,c.first_name, count(a.account_id) as total_bank_account from customers c
left join accounts a on a.customer_id=c.customer_id
group by c.customer_id , c.first_name having total_bank_account >1;


select c.customer_id,c.first_name,a.account_type,count(t.transaction_id) from customers c
inner join accounts a 
on c.customer_id=a.customer_id
inner join transactions t
on a.account_id=t.account_id
group by 
c.customer_id,c.first_name,a.account_type;

select * from transactions;

select a.account_type,sum(t.amount) from accounts a
inner join transactions t
on a.account_id=t.account_id
group by a.account_type;

select a.account_type, count(t.transaction_id) from accounts a inner join
transactions t
on a.account_id=t.account_id
group by a.account_type
having count(t.transaction_id)>1000;

SELECT AVG(annual_income)
FROM customers;


SELECT
    customer_id,
    first_name,
    annual_income
FROM customers
WHERE annual_income < (
    SELECT AVG(annual_income)
    FROM customers
);

SELECT
    account_type,
    SUM(balance) AS total_balance
FROM accounts
GROUP BY account_type
HAVING SUM(balance) > 5000000;

select * from customers where annual_income >
(select avg(annual_income) from customers);



select * from customers where annual_income <
(select avg(annual_income) from customers);


select * from customers where annual_income =
(select max(annual_income) from customers);



SELECT
    c1.customer_id,
    c1.first_name,
    c1.city,
    c1.annual_income
FROM customers c1
WHERE c1.annual_income > (
    SELECT AVG(c2.annual_income)
    FROM customers c2
    WHERE c2.city = c1.city
);

#CTEs (common table expressions)

with average_income as
(select avg(annual_income) as avg_income from customers)
select * from customers c cross join
average_income a 
where c.annual_income > a.avg_income;

WITH higher_income_customers AS (
    SELECT
        customer_id,
        first_name,
        annual_income
    FROM customers
    WHERE annual_income > 50000
)
SELECT *
FROM higher_income_customers;


with higher_income_customers as
(select customer_id,first_name, annual_income from customers where annual_income >50000)
select * from higher_income_customers;
 
 
with maximum_income as
(select * from customers where annual_income>50000)
select * from maximum_income;


with minimum_salary as
(select * from customers where annual_income<30000)
select * from minimum_salary;

with city_average_income as 
(select city, avg(annual_income) as average_income
from customers
group by city)
select * from city_average_income;

with city_customer_count as
(select city, count(customer_id) from customers 
group by city)
select * from city_customer_count;


with large_customer_cities as
(select city, count(customer_id) from customers 
group by city  having count(customer_id)>100)
select * from large_customer_cities;


WITH customer_account_summary AS (
    SELECT
        c.customer_id,c.first_name,Count(a.account_id)
    FROM customers c
    INNER JOIN accounts a
        ON c.customer_id=a.customer_id
    GROUP BY c.customer_id,c.first_name
)
SELECT *
FROM customer_account_summary;



with multiple_account_customers as
(select c.customer_id,count(a.account_id) from customers c
inner join accounts a
on c.customer_id =a.customer_id
group by c.customer_id  having count(a.account_id)>1)
select * from multiple_account_customers;

SELECT
    customer_id,
    first_name,
    annual_income,
    AVG(annual_income) OVER() AS average_income
FROM customers;


select customer_id, first_name,annual_income ,max(annual_income) over() as highest_income
from customers;

select customer_id, first_name,annual_income ,avg(annual_income) over() as highest_income
from customers;

SELECT
    customer_id,
    first_name,
    city,
    annual_income,
    AVG(annual_income) OVER(PARTITION BY city) AS city_average_income
FROM customers;


SELECT
    account_type,
    AVG(balance) OVER(PARTITION BY account_type) AS average_balance
FROM accounts;
SELECT
    account_id,
    transaction_id,
    amount,
    SUM(amount) OVER(PARTITION BY account_id) AS total_account_transactions
FROM transactions;



SELECT
    customer_id,
    first_name,
    annual_income,
    ROW_NUMBER() OVER(ORDER BY annual_income DESC) AS row_num
FROM customers;

SELECT
    customer_id,
    first_name,
    annual_income,
DENSE_RANK() OVER(ORDER BY annual_income DESC)
from customers;    


WITH city_customer_ranks AS (
    SELECT
        customer_id,
        first_name,
        city,
        annual_income,
        DENSE_RANK() OVER(
            PARTITION BY city
            ORDER BY annual_income DESC
        ) AS city_income_rank
    FROM customers
)
SELECT *
FROM city_customer_ranks
WHERE city_income_rank <= 3;


select* from customers;

with highest_bank_balance as
(select account_id, customer_id, account_type, balance, 
dense_rank() 
over(partition by account_type 
order by balance desc) as balance_rank
from accounts)
select * from highest_bank_balance
where balance_rank<=2;


with top_accounts_by_type as
(select account_id, customer_id, account_type, balance,
dense_rank()
over (partition by account_type 
order by balance desc) as balance_rank
 from accounts)
select * from  top_accounts_by_type 
where balance_rank<=3;


SELECT
    account_id,
    transaction_id,
    amount,
    LAG(amount) OVER(
        PARTITION BY account_id
        ORDER BY transaction_date
    ) AS previous_amount
FROM transactions;

SELECT
    account_id,
    transaction_id,
    amount,
    LEAD(amount) OVER(
        PARTITION BY account_id
        ORDER BY transaction_date
    ) AS NEXT_amount
FROM transactions;







SELECT
    customer_id,
    first_name,
    annual_income,
    CASE
        WHEN annual_income > 80000 THEN 'High Income'
        WHEN annual_income > 40000 THEN 'Medium Income'
        ELSE 'Low Income'
    END AS income_category
FROM customers;


select* from accounts;

SELECT customer_id, annual_income, 
case
     when annual_income >60000 then'high income'
	when annual_income >30000 then 'medium income'
else 'low income'
end as income_category
from customers;



WITH account_categories AS (
    SELECT
        account_id,
        CASE
            WHEN balance > 100000 THEN 'Premium'
            WHEN balance > 50000 THEN 'Standard'
            ELSE 'Basic'
        END AS account_category
    FROM accounts
)
SELECT
    account_category,
    COUNT(account_id) AS total_accounts
FROM account_categories
GROUP BY account_category;



WITH top_balance AS (
    SELECT
        account_id,
        balance,
        CASE
            WHEN balance > 100000 THEN 'Premium'
            WHEN balance > 50000 THEN 'Standard'
            ELSE 'Basic'
        END AS account_category
    FROM accounts
)
SELECT
    account_category,
    SUM(balance) AS total_balance
FROM top_balance
GROUP BY account_category;

DESCRIBE loans;




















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
