# E-Commerce Order Analytics System

![E-Commerce Order Analytics System](output/screenshort/cover_image.png)

**End-to-End Data Analytics Pipeline using Python, Pandas, MySQL, SQL Analytics & CLI Reporting**

<p align="center">
  <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python" />
  <img src="https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white" alt="Pandas" />
  <img src="https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL" />
  <img src="https://img.shields.io/badge/SQL-025E8C?style=for-the-badge&logo=sqlite&logoColor=white" alt="SQL" />
  <img src="https://img.shields.io/badge/Data%20Analytics-6A5ACD?style=for-the-badge&logo=powerbi&logoColor=white" alt="Data Analytics" />
  <img src="https://img.shields.io/badge/ETL-7B2CBF?style=for-the-badge&logo=apacheairflow&logoColor=white" alt="ETL" />
  <img src="https://img.shields.io/badge/Business%20Intelligence-0F4C81?style=for-the-badge&logo=tableau&logoColor=white" alt="Business Intelligence" />
  <img src="https://img.shields.io/badge/CLI%20Reporting-111827?style=for-the-badge&logo=windows-terminal&logoColor=white" alt="CLI Reporting" />
</p>

---

## Overview

The **E-Commerce Order Analytics System** is a complete end-to-end data engineering and analytics project built with **Python** and **MySQL**. It simulates a real production analytics workflow by taking raw e-commerce CSV files through a full lifecycle of cleaning, validation, relational modeling, loading, SQL analytics, business intelligence, and automated reporting.

This project covers:

- Raw dataset generation
- Data cleaning and standardization with Pandas
- Data validation and quality checks
- Database design and normalization
- ETL processing into MySQL
- Advanced SQL analytics
- Customer segmentation
- Revenue analysis
- Cohort analysis
- Retention analysis
- CLI-based reporting
- Automated CSV exports
- Automated chart generation

The result is a practical analytics pipeline that mirrors how a real-world e-commerce data team would prepare, model, analyze, and report on transactional data.

---

## Objectives

| Objective | Description |
|---|---|
| ✅ Generate realistic e-commerce datasets | Build transactional datasets that resemble a production retail environment. |
| ✅ Clean inconsistent data using Pandas | Standardize text, dates, numeric fields, and missing values. |
| ✅ Validate datasets | Detect invalid foreign keys, duplicates, and inconsistent values. |
| ✅ Load cleaned data into MySQL | Move trusted data into a relational database for analysis. |
| ✅ Design normalized relational database | Organize data into connected tables with clear relationships. |
| ✅ Perform advanced SQL analytics | Use joins, aggregations, window functions, and CTEs. |
| ✅ Generate business insights | Translate raw transaction data into actionable insights. |
| ✅ Build CLI Reporting Tool | Produce reports directly from the terminal. |
| ✅ Generate automated CSV reports | Save analytics outputs in reusable CSV format. |
| ✅ Generate automated charts | Create visual summaries of revenue, customers, products, payments, and returns. |

---

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | Core scripting, ETL, analytics, and CLI automation |
| Pandas | Data cleaning, transformation, and reporting |
| NumPy | Numerical operations and data processing support |
| SQLAlchemy | MySQL engine and database connectivity |
| PyMySQL | MySQL driver for Python |
| MySQL Workbench | Database design, query execution, and inspection |
| MySQL Server | Relational database storage and analytics layer |
| VS Code | Development environment |
| Jupyter Notebook | Data exploration and cleaning workflow |
| Matplotlib | Chart generation |
| Git | Version control |
| GitHub | Repository hosting and collaboration |
| CSV | Raw and cleaned dataset format |

---

## Project Architecture

```mermaid
flowchart TD
    A[Raw CSV] --> B[Data Cleaning]
    B --> C[Validation]
    C --> D[Clean CSV]
    D --> E[MySQL Database]
    E --> F[SQL Analytics]
    F --> G[Python CLI]
    G --> H[CSV Reports]
    G --> I[Charts]
    H --> J[Business Insights]
    I --> J
```

---

## Project Folder Structure

```text
E-Commerce-Order-Analytics-System/
│
├── cli_report/
│   └── report_cli.py
│
├── data/
│   ├── raw/
│   │   ├── customers.csv
│   │   ├── data_dictionary.md
│   │   ├── order_items.csv
│   │   ├── orders.csv
│   │   ├── payments.csv
│   │   ├── products.csv
│   │   └── returns.csv
│   └── cleaned/
│       ├── customers_cleaned.csv
│       ├── order_items_cleaned.csv
│       ├── orders_cleaned.csv
│       ├── payments_cleaned.csv
│       ├── products_cleaned.csv
│       └── returns_cleaned.csv
│
├── database/
│   ├── db_connection.py
│   ├── load_data.py
│   └── test_connection.py
│
├── notebooks/
│   └── data_cleaning.ipynb
│
├── output/
│   ├── query_results/
│   │   ├── monthly_revenue_report.csv
│   │   ├── monthly_revenue_trend.png
│   │   ├── payment_method_distribution.png
│   │   ├── payment_method_report.csv
│   │   ├── return_analysis_report.csv
│   │   ├── return_reasons_chart.png
│   │   ├── summary_report.csv
│   │   ├── top_customers_chart.png
│   │   ├── top_customers_report.csv
│   │   ├── top_products_chart.png
│   │   └── top_products_report.csv
│   └── screenshort/
│
├── sql/
│   ├── 01_basic_queries.sql
│   ├── 02_joins.sql
│   ├── 03_aggregation.sql
│   ├── 04_window_functions.sql
│   ├── 05_cte.sql
│   ├── 06_customer_segmentation.sql
│   ├── 07_revenue_analysis.sql
│   ├── 08_cohort_analysis.sql
│   ├── 09_retention_analysis.sql
│   └── 10_dashboard_queries.sql
│
├── requirements.txt
└── README.md
```

---

## Dataset Details

The raw datasets intentionally contain realistic quality issues such as missing values, duplicate rows, invalid foreign keys, inconsistent casing, negative values, and incomplete records to simulate a production cleaning workflow.

| Table Name | Rows | Columns | Description |
|---|---:|---:|---|
| `customers` | 5,030 | 8 | Customer master data including identity, contact details, location, and signup date. |
| `products` | 500 | 5 | Product catalog with category, price, and stock quantity. |
| `orders` | 20,040 | 4 | Order header records containing customer reference, date, and order status. |
| `order_items` | 50,176 | 5 | Line-item level order details with quantity and unit pricing. |
| `payments` | 20,000 | 6 | Payment transactions, status, method, amount, and payment date. |
| `returns` | 1,479 | 5 | Return records including reason, refund amount, and return date. |

---

## Data Cleaning Process

The cleaning workflow is designed to convert unreliable raw CSV files into validated analytics-ready datasets.

### Cleaning operations performed

- **Missing Values**: Identified and handled missing emails, phone numbers, order dates, and other null fields.
- **Duplicate Removal**: Removed repeated customer and order rows.
- **Phone Cleaning**: Standardized phone number formats and removed invalid characters.
- **Email Cleaning**: Normalized email values and corrected inconsistent formatting.
- **Date Formatting**: Converted date fields to a consistent datetime format.
- **Foreign Key Validation**: Checked that customer, order, and product references exist in parent tables.
- **Data Type Conversion**: Converted numeric, text, and date fields into correct data types.
- **Invalid Value Removal**: Removed negative prices, negative quantities, and other invalid records.

This step ensures the data is trustworthy before it is loaded into MySQL for analytics.

---

## MySQL Database Design

The database follows a normalized relational design that supports efficient storage, integrity, and analytics.

### Tables and relationships

- **Customers**
  - **Primary Key**: `customer_id`
  - Stores customer identity, contact, and location data.

- **Products**
  - **Primary Key**: `product_id`
  - Stores product catalog details, category, pricing, and stock.

- **Orders**
  - **Primary Key**: `order_id`
  - **Foreign Key**: `customer_id` → `customers.customer_id`
  - Stores order-level transaction data.

- **Order Items**
  - **Primary Key**: `order_item_id`
  - **Foreign Keys**: `order_id` → `orders.order_id`, `product_id` → `products.product_id`
  - Stores line-item order details.

- **Payments**
  - **Primary Key**: `payment_id`
  - **Foreign Key**: `order_id` → `orders.order_id`
  - Stores payment method, status, amount, and date.

- **Returns**
  - **Primary Key**: `return_id`
  - **Foreign Key**: `order_id` → `orders.order_id`
  - Stores return reason, refund amount, and return date.

### Normalization

The schema is structured to reduce redundancy, preserve data integrity, and support analytical queries across customers, orders, products, payments, and returns. The design follows a practical **3NF-style** relational model.

---

## ETL Pipeline

```text
Raw CSV
   ↓
Pandas Cleaning
   ↓
Validation
   ↓
Clean CSV
   ↓
Python
   ↓
MySQL
   ↓
Analytics
```

### Step-by-step flow

1. **Raw CSV** files are created or collected as source input.
2. **Pandas Cleaning** standardizes and transforms the data.
3. **Validation** ensures the cleaned data is complete and consistent.
4. **Clean CSV** files are saved for repeatable loading.
5. **Python** scripts manage connectivity and data ingestion.
6. **MySQL** stores the structured relational data.
7. **Analytics** are produced using SQL and Python reporting.

---

## SQL Analytics

The SQL layer is organized into modular scripts so each analysis area can be run and maintained independently.

| SQL Module | Focus |
|---|---|
| `01_basic_queries.sql` | Foundational filtering, selection, and basic exploration. |
| `02_joins.sql` | Multi-table joins for customer, order, and product relationships. |
| `03_aggregation.sql` | Grouping, counting, summing, and summary metrics. |
| `04_window_functions.sql` | Ranking, running totals, and analytical window calculations. |
| `05_cte.sql` | Common table expressions for reusable and readable query logic. |
| `06_customer_segmentation.sql` | Customer grouping and segmentation analysis. |
| `07_revenue_analysis.sql` | Revenue trends, category performance, and sales breakdowns. |
| `08_cohort_analysis.sql` | Cohort-based customer behavior analysis. |
| `09_retention_analysis.sql` | Repeat purchase and retention measurement. |
| `10_dashboard_queries.sql` | Dashboard-ready summary queries for executive reporting. |

---

## CLI Reporting Tool

The command-line reporting tool generates quick analytics outputs directly from the terminal, making it easy to refresh reports without opening a notebook.

### Available commands

- `python cli_report/report_cli.py summary`  
  Produces a high-level business snapshot with total customers, products, orders, and revenue.

- `python cli_report/report_cli.py revenue`  
  Generates the monthly revenue report and a revenue trend chart.

- `python cli_report/report_cli.py top_customers`  
  Identifies the top-spending customers and saves a bar chart.

- `python cli_report/report_cli.py top_products`  
  Lists the best-performing products by revenue and saves a chart.

- `python cli_report/report_cli.py payments`  
  Summarizes payment method usage and creates a payment distribution chart.

- `python cli_report/report_cli.py returns`  
  Breaks down return reasons and saves a return analysis chart.

The CLI writes CSV reports and PNG charts into `output/query_results/`.

---

## Generated Reports

| Report | File |
|---|---|
| Summary Report | `output/query_results/summary_report.csv` |
| Revenue Report | `output/query_results/monthly_revenue_report.csv` |
| Customer Report | `output/query_results/top_customers_report.csv` |
| Product Report | `output/query_results/top_products_report.csv` |
| Payment Report | `output/query_results/payment_method_report.csv` |
| Return Report | `output/query_results/return_analysis_report.csv` |

These outputs are generated automatically by the CLI and are ready for downstream analysis or presentation.

---

## Generated Charts

The following chart paths are provided as README placeholders. If you want to keep images in a dedicated docs folder, copy the generated PNGs there and keep the filenames below.

| Chart | Placeholder Path | Current Generated File |
|---|---|---|
| Revenue Trend | `images/revenue_chart.png` | `output/query_results/monthly_revenue_trend.png` |
| Top Customers | `images/top_customers.png` | `output/query_results/top_customers_chart.png` |
| Top Products | `images/top_products.png` | `output/query_results/top_products_chart.png` |
| Payment Distribution | `images/payment_distribution.png` | `output/query_results/payment_method_distribution.png` |
| Return Analysis | `images/return_analysis.png` | `output/query_results/return_reasons_chart.png` |

---

## How to Run

### 1) Clone the repository

Clone the project from GitHub and open it in VS Code or your preferred editor.

### 2) Install requirements

Use the provided `requirements.txt` to install dependencies.

### 3) Connect to MySQL

Make sure MySQL Server is running and the database credentials in `database/db_connection.py` match your local setup.

### 4) Create the database

Create the MySQL database named `ecommerce_order_analytics` and prepare the schema tables before loading data.

### 5) Load the cleaned datasets

Run the loader script to insert the cleaned CSV files into MySQL.

### 6) Run SQL files

Execute the SQL scripts in the `sql/` folder to explore the data and generate analytics.

### 7) Run CLI reports

Use the CLI commands to generate summaries, CSV reports, and charts.

### 8) Generate charts

Charts are created automatically by the CLI and saved under `output/query_results/`.

---

## Installation Commands

```bash
git clone <your-repository-url>
cd E-Commerce-Order-Analytics-System
pip install -r requirements.txt
python database/test_connection.py
python database/load_data.py
python cli_report/report_cli.py summary
python cli_report/report_cli.py revenue
python cli_report/report_cli.py top_customers
python cli_report/report_cli.py top_products
python cli_report/report_cli.py payments
python cli_report/report_cli.py returns
```

---

## Business Insights

This project is designed to surface strategic insights for e-commerce decision-making.

### Revenue trends

Track monthly revenue movement to identify growth periods, seasonality, and performance spikes.

### Customer spending

Understand which customers contribute the highest revenue and how buying behavior differs by segment.

### Best products

Identify top-selling products and categories that drive the most value.

### Payment preferences

Analyze payment method usage to improve checkout optimization and customer convenience.

### Return reasons

Review return patterns to reduce product friction and improve fulfillment quality.

### Retention

Measure repeat behavior and retention cohorts to understand long-term customer value.

### Repeat customers

Detect loyal customers and high-value buyer groups for targeted engagement campaigns.

---

## Future Enhancements

- Power BI Dashboard
- Streamlit Dashboard
- Docker
- Cloud Deployment
- REST APIs
- Machine Learning
- Recommendation Engine

---

## Author

**Sanni Kumar**

- GitHub: https://github.com/sannikumar85
- LinkedIn:https://www.linkedin.com/in/sanni-kumar-gupta-10792b290/
- Email: sannikumargupta43@gmail.com

---

## License

This project is licensed under the **MIT License**.

---

## ⭐ Star the Project

⭐ If you found this project useful, please give it a star on GitHub.

---

## Project Screenshots

The screenshot gallery below uses the real files committed in `output/screenshort/`, so the images render correctly on GitHub once the repository is pushed.

<details>
<summary><strong>01–08: Project setup and data preparation</strong></summary>

| # | Screenshot |
|---|---|
| 01 | ![Project Structure](output/screenshort/01_project_structure.png.png) |
| 02 | ![Raw Dataset Files](output/screenshort/02_raw_dataset_files.png.png) |
| 03 | ![Cleaned Dataset Files](output/screenshort/03_cleaned_dataset_files.png.png) |
| 04 | ![Data Cleaning Output](output/screenshort/04_dataset_connection.png) |
| 05 | ![Data Loaded Successfully](output/screenshort/05_dataset_loaded.png) |
| 06 | ![MySQL Tables Created](output/screenshort/06_mysql_tables.png.png) |
| 07 | ![Loaded Customers Data](output/screenshort/07_loaded_customers_data.png.png) |
| 08 | ![Total Records Summary](output/screenshort/08_total_records_summary.png.png) |

</details>

<details>
<summary><strong>09–18: SQL joins, summaries, and revenue analysis</strong></summary>

| # | Screenshot |
|---|---|
| 09 | ![Orders by Status](output/screenshort/09_orders_by_status.png.png) |
| 10 | ![Top 10 Expensive Products](output/screenshort/10_top_10_expensive_products.png.png) |
| 11 | ![Customers by State](output/screenshort/11_customers_by_state.png.png) |
| 12 | ![Payment Status Summary](output/screenshort/12_payment_status_summary.png.png) |
| 13 | ![Customer Orders Join](output/screenshort/13_customer_orders_join.png.png) |
| 14 | ![Complete Order Details Join](output/screenshort/14_complete_order_details_join.png.png) |
| 15 | ![Returned Orders Join](output/screenshort/15_returned_orders_join.png.png) |
| 16 | ![Revenue by Category](output/screenshort/16_revenue_by_category.png.png) |
| 17 | ![Monthly Revenue Trend](output/screenshort/17_monthly_revenue_trend.png.png) |
| 18 | ![Top Customers by Revenue](output/screenshort/18_top_customers_by_revenue.png.png) |

</details>

<details>
<summary><strong>19–28: Window functions, CTEs, segmentation, and RFM analysis</strong></summary>

| # | Screenshot |
|---|---|
| 19 | ![Customer Rank Window](output/screenshort/19_customer_rank_window.png.png) |
| 20 | ![Running Total Revenue](output/screenshort/20_running_total_revenue.png.png) |
| 21 | ![Dense Rank Products](output/screenshort/21_dense_rank_products.png.png) |
| 22 | ![CTE Top Customers](output/screenshort/22_cte_top_customers.png.png) |
| 23 | ![CTE Monthly Sales](output/screenshort/23_cte_monthly_sales.png.png) |
| 24 | ![CTE Repeat Customers](output/screenshort/24_cte_repeat_customers.png.png) |
| 25 | ![Customer Segments](output/screenshort/25_customer_segments.png.png) |
| 26 | ![RFM Analysis](output/screenshort/26_rfm_analysis.png.png) |
| 27 | ![Revenue by Month](output/screenshort/27_revenue_by_month.png.png) |
| 28 | ![Best Selling Products](output/screenshort/28_best_selling_products.png.png) |

</details>

<details>
<summary><strong>29–35: Cohort analysis, retention, and business summary</strong></summary>

| # | Screenshot |
|---|---|
| 29 | ![Category Performance](output/screenshort/29_category_performance.png.png) |
| 30 | ![Customer Cohort](output/screenshort/30_customer_cohort.png.png) |
| 31 | ![Customer Retention](output/screenshort/31_customer_retention.png.png) |
| 32 | ![Repeat Purchase Rate](output/screenshort/32_repeat_purchase_rate.png.png) |
| 33 | ![Sales Dashboard Query 1](output/screenshort/33_sales_dashboard_query1.png.png) |
| 34 | ![Sales Dashboard Query 2](output/screenshort/34_sales_dashboard_query2.png.png) |
| 35 | ![Final Business Summary](output/screenshort/35_final_business_summary.png.png) |

</details>

<details>
<summary><strong>36–41: CLI report outputs</strong></summary>

| # | Screenshot |
|---|---|
| 36 | ![CLI Summary Report](output/screenshort/36_cli_summary_report.png.png) |
| 37 | ![CLI Revenue Report](output/screenshort/37_cli_revenue_report.png.png) |
| 38 | ![CLI Top Customers Report](output/screenshort/38_cli_top_customers_report.png.png) |
| 39 | ![CLI Top Products Report](output/screenshort/39_cli_top_products_report.png.png) |
| 40 | ![CLI Payment Analysis](output/screenshort/40_cli_payment_analysis.png.png) |
| 41 | ![CLI Return Analysis](output/screenshort/41_cli_return_analysis.png.png) |

</details>