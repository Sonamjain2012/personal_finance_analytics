	CREATE TABLE dim_user (
    user_key SERIAL PRIMARY KEY,
    user_id INT UNIQUE,
    name TEXT,
    age INT,
    city TEXT,
    monthly_income NUMERIC
);

INSERT INTO dim_user (user_id, name, age, city, monthly_income)
SELECT DISTINCT
    user_id,
    name,
    age,
    city,
    monthly_income
FROM staging_users;

CREATE TABLE dim_category (
    category_key SERIAL PRIMARY KEY,
    category_name TEXT UNIQUE
);

INSERT INTO dim_category (category_name)
SELECT DISTINCT category
FROM staging_transactions;


CREATE TABLE dim_payment_mode (
    payment_mode_key SERIAL PRIMARY KEY,
    payment_mode TEXT UNIQUE
);

INSERT INTO dim_payment_mode (payment_mode)
SELECT DISTINCT payment_mode
FROM staging_transactions;


CREATE TABLE dim_date (
    date_key SERIAL PRIMARY KEY,
    full_date DATE UNIQUE,
    year INT,
    month INT,
    day INT,
    quarter INT
);

INSERT INTO dim_date (full_date, year, month, day, quarter)
SELECT DISTINCT
    transaction_date,
    EXTRACT(YEAR FROM transaction_date),
    EXTRACT(MONTH FROM transaction_date),
    EXTRACT(DAY FROM transaction_date),
    EXTRACT(QUARTER FROM transaction_date)
FROM staging_transactions;

CREATE TABLE fact_transactions (
    transaction_key SERIAL PRIMARY KEY,
    user_key INT,
    date_key INT,
    category_key INT,
    payment_mode_key INT,
    amount NUMERIC,
    type TEXT,
    merchant TEXT
);

INSERT INTO fact_transactions
(user_key, date_key, category_key, payment_mode_key, amount, type, merchant)

SELECT
    du.user_key,
    dd.date_key,
    dc.category_key,
    dp.payment_mode_key,
    st.amount,
    st.type,
    st.merchant

FROM staging_transactions st

JOIN dim_user du
ON st.user_id = du.user_id

JOIN dim_date dd
ON st.transaction_date = dd.full_date

JOIN dim_category dc
ON st.category = dc.category_name

JOIN dim_payment_mode dp
ON st.payment_mode = dp.payment_mode;


CREATE TABLE fact_investments (
    investment_key SERIAL PRIMARY KEY,
    user_key INT,
    date_key INT,
    investment_type TEXT,
    invested_amount NUMERIC,
    current_value NUMERIC
);

INSERT INTO fact_investments
(user_key, date_key, investment_type, invested_amount, current_value)

SELECT
    du.user_key,
    dd.date_key,
    si.type,
    si.invested_amount,
    si.current_value

FROM staging_investments si

JOIN dim_user du
ON si.user_id = du.user_id

JOIN dim_date dd
ON si.investment_date = dd.full_date;

SELECT COUNT(*) FROM fact_transactions;
SELECT COUNT(*) FROM fact_investments;
SELECT COUNT(*) FROM dim_user;
