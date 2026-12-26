# Online Electronics Store Database

A relational database project for an online electronics store, built with PostgreSQL.

## Project Overview

This project focuses on designing and implementing a relational database for an online electronics store. It manages customers, products, orders, and order items while demonstrating fundamental SQL and database management concepts.

## Technologies

- PostgreSQL
- pgAdmin 4
- SQL
- GitHub

## Database Structure

The database consists of four tables:

- **customers** – Stores customer information.
- **products** – Stores product details, prices, and stock quantities.
- **orders** – Records customer orders.
- **order_items** – Stores the products and quantities associated with each order.

## Entity Relationship Diagram (ERD)

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--|{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : appears_in

    CUSTOMERS {
        integer customer_id PK
        varchar first_name
        varchar last_name
        varchar email UK
        varchar city
        date registration_date
    }

    PRODUCTS {
        integer product_id PK
        varchar product_name
        varchar category
        numeric price
        integer stock_quantity
    }

    ORDERS {
        integer order_id PK
        integer customer_id FK
        timestamp order_date
        varchar status
    }

    ORDER_ITEMS {
        integer order_item_id PK
        integer order_id FK
        integer product_id FK
        integer quantity
        numeric unit_price
    }
```

## SQL Concepts Implemented

- Database and table creation
- Primary and foreign keys
- Constraints and data integrity
- Data insertion and modification
- Filtering and sorting
- Aggregate functions and grouping
- INNER JOIN, LEFT JOIN, and RIGHT JOIN
- Views
- Indexes
- Query execution plans
- Transactions
- Database backup and restoration

## Project Files

The `sql` folder contains:

| File | Description |
|---|---|
| `01_create_tables.sql` | Creates the four database tables |
| `02_insert_sample_data.sql` | Inserts sample records |
| `03_queries.sql` | Contains SQL queries and examples |
| `04_database_objects.sql` | Creates the customer_orders view |

## How to Run

1. Install PostgreSQL and pgAdmin 4.
2. Create a database named `online_store`.
3. Open the Query Tool in pgAdmin.
4. Execute the SQL scripts in this order:
   - `01_create_tables.sql`
   - `02_insert_sample_data.sql`
   - `04_database_objects.sql`
   - `03_queries.sql`


## Project Screenshots

### Database Structure
![Database Structure](screenshots/01_database_structure.png)

### Customers Data
![Customers Data](screenshots/02_customers_data.png)

### Products Data
![Products Data](screenshots/03_products_data.png)

### SQL JOIN Results
![SQL JOIN Results](screenshots/04_join_results.png)

### Customer Orders View
![Customer Orders View](screenshots/05_customer_orders_view.png)

## Project Scope

This project focuses exclusively on the database layer. It does not include a frontend application or backend API.

## Author

Vincent Mendy
