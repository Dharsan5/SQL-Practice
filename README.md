# SQL Practice Project

A beginner-friendly MySQL 8 project for practising SQL fundamentals using a small online-store database.

## Files

Run the files in this order in MySQL Workbench or another MySQL 8 client:

1. `sql/01_create_database_tables.sql` – creates the database and tables with constraints.
2. `sql/02_insert_sample_data.sql` – inserts sample customers, products, orders and order items.
3. `sql/03_basic_queries.sql` – SELECT, WHERE, DISTINCT, ORDER BY, LIMIT, INSERT, UPDATE and DELETE examples.
4. `sql/04_joins.sql` – INNER, LEFT and RIGHT JOIN examples.
5. `sql/05_aggregate_group_by_having.sql` – aggregate functions, GROUP BY and HAVING.
6. `sql/06_subqueries.sql` – scalar, IN and correlated subquery examples.

> Use a local practice database only. The UPDATE and DELETE examples in `03_basic_queries.sql` are wrapped in transactions and rolled back so the sample data remains unchanged.

## Requirements

- MySQL Server 8.0+
- MySQL Workbench (optional, but beginner-friendly)

## What this project demonstrates

- Relational database design
- Primary keys and foreign keys
- NOT NULL, UNIQUE, CHECK and DEFAULT constraints
- Basic CRUD operations
- Filtering and sorting
- Joins
- Subqueries
- Aggregate functions
- GROUP BY and HAVING

## GitHub submission

Create a public GitHub repository named `SQL-Practice`, upload this folder's contents, and submit the repository URL in your placement application. Do not submit a URL until the repository has actually been created.
