import pandas as pd
from sqlalchemy import create_engine

engine = create_engine("postgresql+psycopg2://postgres:Sonam%401234@localhost:5432/finsight")

def load_csv(file_path, table_name, date_columns=None):
    df = pd.read_csv(file_path)

    if date_columns:
        for col in date_columns:
            df[col] = pd.to_datetime(df[col])

    df.to_sql(table_name, engine, if_exists="append", index=False)
    print(f"{table_name} loaded successfully!")

load_csv(r"E:\Project\personal_finance_analytics\data\finsight_users.csv", "staging_users")
load_csv(r"E:\Project\personal_finance_analytics\data\finsight_transactions.csv", "staging_transactions", ["transaction_date"])
load_csv(r"E:\Project\personal_finance_analytics\data\finsight_investments.csv", "staging_investments", ["investment_date"])