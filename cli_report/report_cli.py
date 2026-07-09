import sys
from pathlib import Path

import pandas as pd
import matplotlib.pyplot as plt
from sqlalchemy import create_engine

# -----------------------------
# Database Connection
# -----------------------------
DB_USER = "root"
DB_PASSWORD = "123456789"
DB_HOST = "localhost"
DB_PORT = "3306"
DB_NAME = "ecommerce_order_analytics"

engine = create_engine(
    f"mysql+pymysql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
)

# -----------------------------
# Output Folder
# -----------------------------
BASE_DIR = Path(__file__).resolve().parent.parent
OUTPUT_DIR = BASE_DIR / "output" / "query_results"
OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

print("Saving reports to:", OUTPUT_DIR.resolve())


# -----------------------------
# Utility Functions
# -----------------------------
def save_csv(df, filename):
    path = OUTPUT_DIR / filename
    df.to_csv(path, index=False)
    print(f"CSV saved: {path}")


def save_bar_chart(df, x_col, y_col, title, filename):
    plt.figure(figsize=(11, 6))
    plt.barh(df[x_col], df[y_col])
    plt.xlabel(y_col)
    plt.ylabel(x_col)
    plt.title(title)
    plt.tight_layout()

    path = OUTPUT_DIR / filename
    plt.savefig(path, dpi=300)
    plt.close()

    print(f"Chart saved: {path}")


def save_line_chart(df, x_col, y_col, title, filename):
    plt.figure(figsize=(12, 6))
    plt.plot(df[x_col], df[y_col], marker="o")
    plt.xlabel(x_col)
    plt.ylabel(y_col)
    plt.title(title)
    plt.xticks(rotation=45)
    plt.tight_layout()

    path = OUTPUT_DIR / filename
    plt.savefig(path, dpi=300)
    plt.close()

    print(f"Chart saved: {path}")


def save_pie_chart(df, label_col, value_col, title, filename):
    plt.figure(figsize=(8, 8))
    plt.pie(df[value_col], labels=df[label_col], autopct="%1.1f%%")
    plt.title(title)
    plt.tight_layout()

    path = OUTPUT_DIR / filename
    plt.savefig(path, dpi=300)
    plt.close()

    print(f"Chart saved: {path}")


# -----------------------------
# Summary Report
# -----------------------------
def summary():
    query = """
    SELECT
        (SELECT COUNT(*) FROM customers) AS total_customers,
        (SELECT COUNT(*) FROM products) AS total_products,
        (SELECT COUNT(*) FROM orders) AS total_orders,
        (SELECT ROUND(SUM(total_price), 2) FROM order_items) AS total_revenue;
    """

    df = pd.read_sql(query, engine)

    print("\n========== E-Commerce Summary ==========\n")
    print(f"Total Customers : {df.iloc[0]['total_customers']}")
    print(f"Total Products  : {df.iloc[0]['total_products']}")
    print(f"Total Orders    : {df.iloc[0]['total_orders']}")
    print(f"Total Revenue   : ₹ {df.iloc[0]['total_revenue']:,.2f}")

    save_csv(df, "summary_report.csv")


# -----------------------------
# Revenue Report + Graph
# -----------------------------
def revenue():
    query = """
    SELECT
        DATE_FORMAT(o.order_date, '%%Y-%%m') AS month,
        ROUND(SUM(oi.total_price), 2) AS revenue,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY DATE_FORMAT(o.order_date, '%%Y-%%m')
    ORDER BY month;
    """

    df = pd.read_sql(query, engine)

    print("\n========== Monthly Revenue Report ==========\n")
    print(df.to_string(index=False))

    save_csv(df, "monthly_revenue_report.csv")
    save_line_chart(
        df,
        "month",
        "revenue",
        "Monthly Revenue Trend",
        "monthly_revenue_trend.png"
    )


# -----------------------------
# Top Customers Report + Graph
# -----------------------------
def top_customers():
    query = """
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        ROUND(SUM(oi.total_price), 2) AS total_spent
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_id, customer_name
    ORDER BY total_spent DESC
    LIMIT 10;
    """

    df = pd.read_sql(query, engine)

    print("\n========== Top 10 Customers ==========\n")
    print(df.to_string(index=False))

    save_csv(df, "top_customers_report.csv")
    save_bar_chart(
        df.sort_values("total_spent"),
        "customer_name",
        "total_spent",
        "Top 10 Customers by Revenue",
        "top_customers_chart.png"
    )


# -----------------------------
# Top Products Report + Graph
# -----------------------------
def top_products():
    query = """
    SELECT
        p.product_name,
        p.category,
        SUM(oi.quantity) AS quantity_sold,
        ROUND(SUM(oi.total_price), 2) AS revenue
    FROM products p
    JOIN order_items oi
        ON p.product_id = oi.product_id
    GROUP BY p.product_name, p.category
    ORDER BY revenue DESC
    LIMIT 10;
    """

    df = pd.read_sql(query, engine)

    print("\n========== Top 10 Products ==========\n")
    print(df.to_string(index=False))

    save_csv(df, "top_products_report.csv")
    save_bar_chart(
        df.sort_values("revenue"),
        "product_name",
        "revenue",
        "Top 10 Products by Revenue",
        "top_products_chart.png"
    )


# -----------------------------
# Payment Report + Graph
# -----------------------------
def payments():
    query = """
    SELECT
        payment_method,
        COUNT(*) AS total_transactions,
        ROUND(SUM(amount), 2) AS total_amount
    FROM payments
    GROUP BY payment_method
    ORDER BY total_amount DESC;
    """

    df = pd.read_sql(query, engine)

    print("\n========== Payment Method Analysis ==========\n")
    print(df.to_string(index=False))

    save_csv(df, "payment_method_report.csv")
    save_pie_chart(
        df,
        "payment_method",
        "total_amount",
        "Payment Method Distribution",
        "payment_method_distribution.png"
    )


# -----------------------------
# Return Report + Graph
# -----------------------------
def returns():
    query = """
    SELECT
        return_reason,
        COUNT(*) AS total_returns,
        ROUND(SUM(refund_amount), 2) AS total_refund
    FROM returns
    GROUP BY return_reason
    ORDER BY total_returns DESC;
    """

    df = pd.read_sql(query, engine)

    print("\n========== Return Analysis ==========\n")
    print(df.to_string(index=False))

    save_csv(df, "return_analysis_report.csv")
    save_bar_chart(
        df.sort_values("total_returns"),
        "return_reason",
        "total_returns",
        "Return Reasons Analysis",
        "return_reasons_chart.png"
    )


# -----------------------------
# Help Menu
# -----------------------------
def show_help():
    print("\n========== Available Reports ==========\n")
    print("python cli_report/report_cli.py summary")
    print("python cli_report/report_cli.py revenue")
    print("python cli_report/report_cli.py top_customers")
    print("python cli_report/report_cli.py top_products")
    print("python cli_report/report_cli.py payments")
    print("python cli_report/report_cli.py returns")


# -----------------------------
# Main Program
# -----------------------------
if __name__ == "__main__":
    if len(sys.argv) != 2:
        show_help()
        sys.exit()

    report = sys.argv[1].lower()

    if report == "summary":
        summary()
    elif report == "revenue":
        revenue()
    elif report == "top_customers":
        top_customers()
    elif report == "top_products":
        top_products()
    elif report == "payments":
        payments()
    elif report == "returns":
        returns()
    else:
        print("\nInvalid report name.")
        show_help()