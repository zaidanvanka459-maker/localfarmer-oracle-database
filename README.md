# LocalFarmer – Supply Chain & Sales Relational Database

A normalized relational database for a local agricultural business, covering **procurement from farmers, product inventory, and retail sales to customers**. Built in Oracle SQL and run in Oracle APEX as an academic project at BINUS University (course ISYS6892003, class BA17, group project).

## What's inside

- **9 tables**: `Farmer`, `Customer`, `Staff`, `ProductType`, `Product`, `PurchaseTransaction`, `SalesTransaction`, `DetailPurchaseTransaction`, `DetailSalesTransaction`
- **128 sample rows**: 12 farmers, 12 customers, 12 staff, 10 product types, 18 products, and 64 transaction records (12 purchases, 12 sales, 20 purchase details, 20 sales details)
- **Data integrity rules**: regex-checked primary key formats (e.g. `FR001`, `CU001`), Indonesian phone number format (`08` + 10 digits), email domain validation, foreign keys between all related tables, composite keys on detail tables, and a quantity range rule (40 to 80) on purchase details
- **8 analytical queries**: multi-table `JOIN`s, subqueries, `CROSS JOIN`, `GROUP BY` / `HAVING` aggregations, and string/date transformations (`SUBSTR`, `REPLACE`, `TO_CHAR`, `EXTRACT`)

## Tech

Oracle SQL (DDL / DML), Oracle APEX, relational database design

## Repository structure

```
sql/
  01_create_tables.sql        schema and constraints
  02_insert_data.sql          sample data
  03_analytical_queries.sql   8 analytical queries
screenshots/                  table list and query results from Oracle APEX
```

## How to run

1. Open Oracle APEX (SQL Workshop > SQL Commands) or any Oracle SQL client.
2. Run `sql/01_create_tables.sql`, then `sql/02_insert_data.sql`, then `sql/03_analytical_queries.sql`.

## Queries

| # | Business question | Techniques |
|---|---|---|
| 3 | Transactions per customer handled by female staff | JOIN, GROUP BY |
| 4 | Product categories with total purchase cost over 100,000 | JOIN, GROUP BY, HAVING |
| 5 | March purchases by farmer: product count and total quantity | JOIN, EXTRACT, TO_CHAR |
| 6 | Sales per product by female staff (more than 1 unit sold) | JOIN, GROUP BY, HAVING |
| 7 | Customers with average purchase quantity above 15 | Subquery, SUBSTR |
| 8 | Vegetable and livestock sales by staff and date | Subquery, JOIN, TO_CHAR |
| 9 | Early-2024 farmer purchases above the average quantity | CROSS JOIN, subquery |
| 10 | Male staff with average sales quantity above 60 | Subquery, REPLACE, UPPER |

Query 10 returns no rows on the current sample data, because no male staff member has an average quantity above 60.

## Screenshots

![Tables created](screenshots/00_tables_created.png)
![Query 3 result](screenshots/query_03_result.png)
![Query 4 result](screenshots/query_04_result.png)

## Author

Muhammad Zaidan Vanka – Information Systems and Management, BINUS University
This was a group assignment. All names and contact details in the sample data are fictional.
