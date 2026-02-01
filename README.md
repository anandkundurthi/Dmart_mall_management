 Dmart Mall Management — Retail Inventory & Sales SQL Project
 Project Overview

The Dmart Mall Management SQL Project is a comprehensive relational database design and analytics system built using SQL (MySQL).
It simulates real-world retail operations including inventory tracking, sales recording, customer behavior analysis, revenue reporting, and business intelligence queries. This project showcases practical experience with database schema design, data modeling, complex SQL queries, and analytical reporting, making it ideal for SQL Developer, Data Analyst, or Backend roles.

 Objective

The goal of this project is to create a robust Retail Inventory & Sales Database that can:

Manage product catalogs, suppliers, and stock levels

Track customer purchases and store billing records

Support advanced analytical and business intelligence queries

Provide meaningful insights for retail strategy and decision making

Key SQL Concepts Demonstrated

This project uses real-world SQL features including:

Schema design & normalization (3NF)

Table relationships with Primary & Foreign Keys

SELECT, JOIN (INNER, LEFT), GROUP BY, HAVING

Aggregate functions (SUM, COUNT, AVG)

Subqueries and window functions (RANK)

Business analytics & reporting queries

✔ Demonstrates both fundamental and advanced SQL techniques.

 Database Schema

The database includes the following tables:

categories – Product categories

suppliers – Supplier details

products – Product master records

inventory – Current stock / stock levels

customers – Customer information

sales – Sales transaction master data

sales_items – Line-item sales details

These tables are linked via appropriate foreign key constraints for referential integrity.

 Repository Structure
Dmart_mall_management/
│
├── create_database.sql
├── create_tables.sql
├── constraints_indexes.sql
├── insert_sample_data.sql
├── business_case_queries.sql
├── README.md
└── .gitignore

 Real-World Business Use Cases

This project includes 20+ real business problems solved with SQL, such as:

Inventory low-stock alerts

Daily and weekly revenue reporting

Top-selling products analysis

Category performance ranking

Repeat customer identification

Inventory valuation and risk analysis

Revenue contribution and trend analysis

These queries represent scenarios encountered in retail analytics and business intelligence roles.

Sample Business Analysis Query
SELECT 
    c.category_name,
    SUM(si.quantity * si.price) AS total_revenue
FROM sales_items si
JOIN products p ON si.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY total_revenue DESC;



This project highlights:

SQL proficiency

Relational database design

Data analysis & querying

Business intelligence

Performance and optimization

Inventory and sales reporting

Analytical thinking and problem solving

Data modeling and schema design

These terms align with common ATS keyword requirements for SQL, Data Analyst, and Developer positions.

Dataset Details

50 products

50 customers

50 inventory records

50 sales transactions

50 sales item entries

This dataset enables realistic analytics and reporting scenarios relevant to retail business systems.

How to Run

Clone the repository:

git clone https://github.com/anandkundurthi/Dmart_mall_management


Open a MySQL client and execute:

create_database.sql
create_tables.sql
insert_sample_data.sql


Run business scenario queries in:

business_case_queries.sql

Future Enhancements

Possible improvements include:

SQL triggers for automated stock adjustment

Stored procedures for invoice generation

Integration with a Node.js backend or REST API

Dashboards with Power BI / Tableau

👤 Author

Anand Venkata Raghava Sai Kundurthi
GitHub: https://github.com/anandkundurthi
