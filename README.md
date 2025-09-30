# Sales Trend Analysis (Task 6)

This project shows how to analyze monthly **sales trends** using **MySQL**.

## Files
- **sales_dataset.csv** – sample order data (36 rows for 2024)
- **task6_sales.sql** – SQL script to create table, insert sample data, and run queries
- **README.md** – this documentation

## Steps to Run
1. Open MySQL Workbench and connect to your server.
2. Run the commands in **task6_sales.sql** to:
   - Create the database `online_sales`
   - Create the table `orders`
   - Insert the sample data
3. If using the CSV:
   - Right-click the `orders` table → **Table Data Import Wizard**
   - Select `sales_dataset.csv` and import
4. Run the queries to see:
   - Monthly revenue and order volume
   - Top 3 months by revenue

## Example Query
```sql
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month_year,
       SUM(amount) AS revenue,
       COUNT(*) AS order_volume
FROM orders
GROUP BY DATE_FORMAT(order_date,'%Y-%m')
ORDER BY month_year;
