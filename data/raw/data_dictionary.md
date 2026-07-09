# E-Commerce Order Analytics Dataset

## Tables

1. customers.csv
- customer_id
- first_name
- last_name
- email
- phone
- city
- state
- signup_date

2. products.csv
- product_id
- product_name
- category
- price
- stock_quantity

3. orders.csv
- order_id
- customer_id
- order_date
- order_status

4. order_items.csv
- order_item_id
- order_id
- product_id
- quantity
- unit_price

5. payments.csv
- payment_id
- order_id
- payment_method
- payment_status
- amount
- payment_date

6. returns.csv
- return_id
- order_id
- return_reason
- refund_amount
- return_date

## Intentional Data Issues Included
- Missing emails and phone numbers
- Duplicate customer and order rows
- Negative product prices
- Negative item quantities
- Invalid foreign keys
- Inconsistent text casing in status/category fields
- Missing order dates
- Negative payment amounts
