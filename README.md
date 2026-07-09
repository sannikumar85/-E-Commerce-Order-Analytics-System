# E-Commerce Order Analytics System

![E-Commerce Order Analytics System](output/query_results/cover_imgae.png)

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

## Project Screenshots

> The gallery below uses placeholder paths in the requested `images/` folder style.

<details>
<summary><strong>01–08: Project setup and data preparation</strong></summary>

| # | Screenshot |
|---|---|
| 01 | ![Project Structure](images/01_project_structure.png) |
| 02 | ![Raw Dataset Files](images/02_raw_dataset_files.png) |
| 03 | ![Cleaned Dataset Files](images/03_cleaned_dataset_files.png) |
| 04 | ![Data Cleaning Output](images/04_data_cleaning_output.png) |
| 05 | ![MySQL Database Created](images/05_mysql_database_created.png) |
| 06 | ![MySQL Tables Created](images/06_mysql_tables_created.png) |
| 07 | ![Python MySQL Connection Success](images/07_python_mysql_connection_success.png) |
| 08 | ![Data Loaded Successfully](images/08_data_loaded_successfully.png) |

</details>

<details>
<summary><strong>09–18: SQL joins, summaries, and revenue analysis</strong></summary>

| # | Screenshot |
|---|---|
| 09 | ![MySQL Loaded Data](images/09_mysql_loaded_data.png) |
| 10 | ![Total Records Summary](images/10_total_records_summary.png) |
| 11 | ![Orders by Status](images/11_orders_by_status.png) |
| 12 | ![Top 10 Expensive Products](images/12_top_10_expensive_products.png) |
| 13 | ![Customers by State](images/13_customers_by_state.png) |
| 14 | ![Payment Status Summary](images/14_payment_status_summary.png) |
| 15 | ![Customer Orders Join](images/15_customer_orders_join.png) |
| 16 | ![Complete Order Details Join](images/16_complete_order_details_join.png) |
| 17 | ![Returned Orders Join](images/17_returned_orders_join.png) |
| 18 | ![Revenue by Category](images/18_revenue_by_category.png) |

</details>

<details>
<summary><strong>19–28: Window functions, CTEs, segmentation, and RFM analysis</strong></summary>

| # | Screenshot |
|---|---|
| 19 | ![Monthly Revenue Trend](images/19_monthly_revenue_trend.png) |
| 20 | ![Top Customers by Revenue](images/20_top_customers_by_revenue.png) |
| 21 | ![Customer Rank Window](images/21_customer_rank_window.png) |
| 22 | ![Running Total Revenue](images/22_running_total_revenue.png) |
| 23 | ![Dense Rank Products](images/23_dense_rank_products.png) |
| 24 | ![CTE Top Customers](images/24_cte_top_customers.png) |
| 25 | ![CTE Monthly Sales](images/25_cte_monthly_sales.png) |
| 26 | ![CTE Repeat Customers](images/26_cte_repeat_customers.png) |
| 27 | ![Customer Segments](images/27_customer_segments.png) |
| 28 | ![RFM Analysis](images/28_rfm_analysis.png) |

</details>

<details>
<summary><strong>29–35: Cohort analysis, retention, and business summary</strong></summary>

| # | Screenshot |
|---|---|
| 29 | ![Revenue by Month](images/29_revenue_by_month.png) |
| 30 | ![Best Selling Products](images/30_best_selling_products.png) |
| 31 | ![Category Performance](images/31_category_performance.png) |
| 32 | ![Customer Cohort](images/32_customer_cohort.png) |
| 33 | ![Customer Retention](images/33_customer_retention.png) |
| 34 | ![Repeat Purchase Rate](images/34_repeat_purchase_rate.png) |
| 35 | ![Final Business Summary](images/35_final_business_summary.png) |

</details>

<details>
<summary><strong>36–41: CLI report outputs</strong></summary>

| # | Screenshot |
|---|---|
| 36 | ![CLI Summary Report](images/36_cli_summary_report.png) |
| 37 | ![CLI Revenue Report](images/37_cli_revenue_report.png) |
| 38 | ![CLI Top Customers Report](images/38_cli_top_customers_report.png) |
| 39 | ![CLI Top Products Report](images/39_cli_top_products_report.png) |
| 40 | ![CLI Payment Analysis](images/40_cli_payment_analysis.png) |
| 41 | ![CLI Return Analysis](images/41_cli_return_analysis.png) |

</details>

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