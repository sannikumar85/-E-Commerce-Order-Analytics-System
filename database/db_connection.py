from sqlalchemy import create_engine

DB_USER = "root"
DB_PASSWORD = "123456789"
DB_HOST = "localhost"
DB_PORT = "3306"
DB_NAME = "ecommerce_order_analytics"

DATABASE_URL = f"mysql+pymysql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"

engine = create_engine(DATABASE_URL)