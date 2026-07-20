# Data Vault Implementation using dbt Cloud and Snowflake

## Assignment Overview

This project demonstrates the implementation of a simple **Data Vault 2.0** model using **dbt Cloud** and **Snowflake**. The objective is to transform raw source data into a Data Vault model by creating Hubs, Links, and Satellites while following dbt best practices for modularity, testing, documentation, and maintainability.

---

# Technologies Used

- Snowflake
- dbt Cloud
- SQL
- GitHub
- Data Vault 2.0

---

# Project Architecture

```
                 Source Data
                      │
                      ▼
               RAW Schema
                      │
                      ▼
              Staging Models
                      │
        ┌─────────────┴─────────────┐
        ▼                           ▼
  Hub Customer                Hub Product
        │                           │
        └─────────────┬─────────────┘
                      ▼
         Link Customer Product
              │             │
              ▼             ▼
      Satellite Customer  Satellite Product
```

---

# Project Structure

```
my_new_project/

│
├── models/
│   ├── staging/
│   │   ├── stg_customers.sql
│   │   ├── stg_products.sql
│   │   └── stg_customer_product.sql
│   │
│   └── datavault/
│       ├── hub_customer.sql
│       ├── hub_product.sql
│       ├── link_customer_product.sql
│       ├── sat_customer.sql
│       ├── sat_product.sql
│       └── schema.yml
│
├── dbt_project.yml
├── README.md
└── packages.yml (if applicable)
```

---

# Database Structure

## RAW Schema

Contains source tables loaded manually.

Tables:

- CUSTOMERS
- PRODUCTS
- CUSTOMER_PRODUCT

---

## STAGING Layer

The staging layer cleans and standardizes raw data before loading into the Data Vault.

Models:

- stg_customers
- stg_products
- stg_customer_product

---

## DATA VAULT Layer

### Hub Customer

Stores unique customer business keys.

Columns

- customer_hk
- customer_bk
- load_date
- record_source

---

### Hub Product

Stores unique product business keys.

Columns

- product_hk
- product_bk
- load_date
- record_source

---

### Link Customer Product

Stores relationships between customers and products.

Columns

- customer_product_link_hk
- customer_hk
- product_hk
- customer_bk
- product_bk
- load_date
- record_source

---

### Satellite Customer

Stores descriptive customer attributes.

Columns

- customer_hk
- customer_bk
- customer_name
- city
- load_date
- record_source

---

### Satellite Product

Stores descriptive product attributes.

Columns

- product_hk
- product_bk
- product_name
- category
- load_date
- record_source

---

# Data Transformation

The transformation pipeline follows these steps:

1. Load sample data into RAW tables.
2. Build staging models using dbt.
3. Create Hub models.
4. Create Link model.
5. Create Satellite models.
6. Validate data using dbt tests.

---

# Data Quality Tests

The project uses dbt built-in tests.

## Unique Tests

- customer_hk
- customer_bk
- product_hk
- product_bk
- customer_product_link_hk

## Not Null Tests

- Hash Keys
- Business Keys
- Load Date
- Record Source
- Descriptive Attributes

## Relationship Tests

Customer Hash Key in Link → Hub Customer

Product Hash Key in Link → Hub Product

Customer Hash Key in Satellite → Hub Customer

Product Hash Key in Satellite → Hub Product

---

# Running the Project

## Build Models

```bash
dbt build
```

## Run Models

```bash
dbt run
```

## Execute Tests

```bash
dbt test
```

## Generate Documentation

```bash
dbt docs generate
```

---

# Logging

Execution logs were generated using dbt Cloud during:

- dbt run
- dbt build
- dbt test

Logs were reviewed to validate successful execution and troubleshoot any issues encountered during development.

---

# Best Practices Followed

- Modular dbt models
- Data Vault 2.0 architecture
- Business Keys and Hash Keys
- Built-in dbt testing
- Model documentation using schema.yml
- Reusable model references using ref()
- Consistent naming conventions
- Version control using GitHub

---

# Challenges Encountered

- Snowflake warehouse configuration
- Schema authorization issues
- Relationship test configuration
- Lineage visualization issue in dbt Fusion IDE

All issues were resolved successfully except the IDE lineage visualization, which did not impact model execution or data quality.

---

# Future Enhancements

- Implement incremental loading
- Add snapshots for historical tracking
- Create reusable hash key macros
- Automate deployment using CI/CD
- Implement source freshness checks

---

# Conclusion

This project successfully implements a Data Vault model using dbt Cloud and Snowflake. It demonstrates modular data transformation, Data Vault modeling principles, automated testing, documentation, and best practices for building scalable and maintainable data pipelines.