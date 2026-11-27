# 🛒 Retail Store Database Analytics

![MySQL](https://img.shields.io/badge/MySQL-005C84?style=for-the-badge&logo=mysql&logoColor=white)
![SQL Queries](https://img.shields.io/badge/SQL_Queries-41-blue?style=for-the-badge)
![Database Tables](https://img.shields.io/badge/Tables-6-success?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge)

<!-- Optional: Add a banner image if you create one -->
<!-- ![Project Banner](images/banner.png) -->

## 📌 Project Overview
Designed and queried a relational database for a **Retail Store** in MySQL to analyze customer purchasing behavior, inventory levels, product categories, and payment trends. Built a normalized 6-table schema (`customers`, `products`, `orders`, `order_items`, `payments`, and `product_reviews`) and executed **41 business queries** across 6 progressive complexity levels to uncover actionable sales insights.

---

## 🗄️ Database Architecture & ER Diagram
- **RDBMS:** MySQL / MySQL Workbench
- **Schema Design:** 6 normalized tables enforcing data integrity through Primary Keys, Foreign Keys, `CHECK` constraints, and One-to-Many relationships.

### Entity-Relationship (ER) Diagram
![Retail Store ER Diagram](images/er_diagram.png)

---

## 📊 Key Business Insights

| Metric / Area | Key Findings |
| :--- | :--- |
| **Order & Revenue Scale** | Processed **400 total orders** generating **₹53,09,237.04** in non-cancelled revenue with an Average Order Value (AOV) of **₹17,402.43**. |
| **Top Product Categories** | **Electronics** led unit sales (**687 units**), followed by **Clothing** (**559 units**) and **Home** (**443 units**). |
| **Payment Preferences** | **Debit Card** (**₹19.31L**) and **Credit Card** (**₹17.55L**) drove the highest transaction volumes, followed closely by Net Banking and UPI. |

### 💡 Strategic Recommendations
- **Category Cross-Selling:** Bundle high-demand **Electronics** with slower-moving categories to increase basket size.
- **Payment Incentives:** Partner with banks to offer instant cashback on **Debit and Credit Card** transactions, capitalizing on customers' preferred payment modes.

---

## 🧠 Key SQL Concepts Demonstrated

| Complexity Level | SQL Techniques & Clauses Used |
| :--- | :--- |
| **Level 1 & 2: Basics & Filtering** | `SELECT`, `DISTINCT`, `WHERE` (`BETWEEN`, `IN`, `LIKE`), `ORDER BY`, `IS NULL`, column aliases (`AS`), arithmetic calculations, `CONCAT()`, and `DATE()` extraction. |
| **Level 3: Aggregations** | `COUNT()`, `SUM()`, `AVG()`, `ROUND()`, and `GROUP BY` across customers, product categories, daily order volumes, and payment methods. |
| **Level 4: Multi-Table Joins** | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and 3-table joins combining customer, order, and payment records. |
| **Level 5 & 6: Subqueries & Sets** | Scalar subqueries, correlated subqueries (`WHERE` and `IN` / `NOT IN`), `UNION`, and `EXISTS` for cross-activity customer engagement analysis. |

---

## 📂 Repository Structure

- 📄 **[retail_store_queries.sql](retail_store_queries.sql)** — Complete, well-commented SQL script covering Levels 1 through 6.
- 📑 **[SQL Project-RETAIL STORE DATABASE ANALYTICS-Shalini_Dubey.pdf](SQL%20Project-RETAIL%20STORE%20DATABASE%20ANALYTICS-Shalini_Dubey.pdf)** — Full visual presentation containing the ER diagram, SQL queries, and output screenshots.
