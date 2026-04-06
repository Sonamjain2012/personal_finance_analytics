CREATE TABLE staging_users (
    user_id INT,
    name TEXT,
    age INT,
    city TEXT,
    monthly_income NUMERIC
);

CREATE TABLE staging_transactions (
    transaction_id INT,
    user_id INT,
    transaction_date DATE,
    amount NUMERIC,
    type TEXT,
    category TEXT,
    payment_mode TEXT,
    merchant TEXT
);

CREATE TABLE staging_investments (
    investment_id INT,
    user_id INT,
    investment_date DATE,
    type TEXT,
    invested_amount NUMERIC,
    current_value NUMERIC
);

COPY staging_users
FROM 'E:/Project/personal_finance_analytics/data/finsight_users.csv'
DELIMITER ','
CSV HEADER;

COPY staging_transactions
FROM 'E:/Project/personal_finance_analytics/data/finsight_transactions.csv'
DELIMITER ','
CSV HEADER;

COPY staging_investments
FROM 'E:/Project/personal_finance_analytics/data/finsight_investments.csv'
DELIMITER ','
CSV HEADER;

drop table staging_users;
drop table staging_transactions;
drop table staging_investments;

SELECT COUNT(*) FROM staging_users;
SELECT COUNT(*) FROM staging_transactions;
SELECT COUNT(*) FROM staging_investments;