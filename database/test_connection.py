from db_connection import engine
from sqlalchemy import text

try:
    with engine.connect() as conn:
        result = conn.execute(text("SELECT DATABASE();"))
        print("✅ Connected Successfully!")
        print("Current Database:", result.fetchone()[0])

except Exception as e:
    print("❌ Connection Failed!")
    print(e)