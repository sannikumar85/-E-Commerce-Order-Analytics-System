import pandas as pd
from sqlalchemy import text
from db_connection import engine

# Folder containing cleaned CSVs
DATA_PATH = "../data/cleaned/"

# Load CSV files
customers = pd.read_csv(DATA_PATH + "customers_cleaned.csv")
products = pd.read_csv(DATA_PATH + "products_cleaned.csv")
orders = pd.read_csv(DATA_PATH + "orders_cleaned.csv")
order_items = pd.read_csv(DATA_PATH + "order_items_cleaned.csv")
payments = pd.read_csv(DATA_PATH + "payments_cleaned.csv")
returns = pd.read_csv(DATA_PATH + "returns_cleaned.csv")

# Clear existing data (important because of foreign keys)
with engine.begin() as conn:
    conn.execute(text("SET FOREIGN_KEY_CHECKS=0;"))
    conn.execute(text("TRUNCATE TABLE returns;"))
    conn.execute(text("TRUNCATE TABLE payments;"))
    conn.execute(text("TRUNCATE TABLE order_items;"))
    conn.execute(text("TRUNCATE TABLE orders;"))
    conn.execute(text("TRUNCATE TABLE products;"))
    conn.execute(text("TRUNCATE TABLE customers;"))
    conn.execute(text("SET FOREIGN_KEY_CHECKS=1;"))

# Upload in parent-child order
customers.to_sql("customers", engine, if_exists="append", index=False)
print("✅ Customers Loaded")

products.to_sql("products", engine, if_exists="append", index=False)
print("✅ Products Loaded")

orders.to_sql("orders", engine, if_exists="append", index=False)
print("✅ Orders Loaded")

order_items.to_sql("order_items", engine, if_exists="append", index=False)
print("✅ Order Items Loaded")

payments.to_sql("payments", engine, if_exists="append", index=False)
print("✅ Payments Loaded")

returns.to_sql("returns", engine, if_exists="append", index=False)
print("✅ Returns Loaded")

print("\n🎉 All cleaned datasets loaded successfully!")