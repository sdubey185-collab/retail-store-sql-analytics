# Retail Store Database Analytics (SQL Mini Project)

## Project Overview
Designed and queried a relational database for a **Retail Store** in MySQL to analyze customer purchasing behavior, inventory levels, product categories, and payment trends. Built a 6-table schema (`customers`, `products`, `orders`, `order_items`, `payments`, and `product_reviews`) and executed 41 business queries across 6 progressive complexity levels.

## Database Architecture & Tools
* **RDBMS:** MySQL / MySQL Workbench
* **Schema Design:** 6 normalized tables with Primary Keys, Foreign Keys, `CHECK` constraints, and One-to-Many relationships
* **Project Files:**
  * `retail_store_queries.sql` — Complete SQL script covering Levels 1 through 6
  * `SQL Project-RETAIL STORE DATABASE ANALYTICS-Shalini_Dubey.pdf` — Full visual presentation with ER diagram, queries, and result outputs

## Key SQL Concepts Demonstrated
* **Level 1 & 2 (Basics, Filtering & Formatting):** `SELECT`, `DISTINCT`, `WHERE` (`BETWEEN`, `IN`, `LIKE`), `ORDER BY`, `IS NULL`, column aliases (`AS`), arithmetic calculations, `CONCAT()`, and `DATE()` extraction.
* **Level 3 (Aggregations):** `COUNT()`, `SUM()`, `AVG()`, `ROUND()`, and `GROUP BY` across customers, product categories, daily order volumes, and payment methods.
* **Level 4 (Multi-Table Queries):** `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and 3-table joins combining customer, order, and payment records.
* **Level 5 & 6 (Subqueries & Set Operations):** Scalar subqueries, correlated subqueries (`WHERE` and `IN` / `NOT IN`), `UNION`, and `EXISTS` for cross-activity customer engagement analysis.

## Key Business Insights
* **Order & Revenue Scale:** Processed **400 total orders** generating **₹53,09,237.04** in non-cancelled revenue with an average order value of **₹17,402.43**.
* **Top Categories:** **Electronics** led unit sales (687 units), followed by **Clothing** (559 units) and **Home** (443 units).
* **Payment Preferences:** **Debit Card** (₹19.31L) and **Credit Card** (₹17.55L) accounted for the highest payment volumes, followed closely by Net Banking and UPI.
