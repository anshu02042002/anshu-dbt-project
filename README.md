# 🚀 dbt Data Engineering Project — Databricks

A production-style **Data Transformation and Analytics project** built using **dbt and Databricks**.

This project demonstrates how raw data can be transformed through a **Bronze → Silver → Gold** architecture using dbt models, Jinja, macros, sources, seeds, tests, and snapshots.

---

## 🏗️ Architecture

```text
                    ┌─────────────────────┐
                    │    Source Data      │
                    │   CSV / Raw Tables  │
                    └──────────┬──────────┘
                               │
                               ▼
                    ┌─────────────────────┐
                    │       BRONZE        │
                    │   Raw / Staging     │
                    │                     │
                    │ • Sales             │
                    │ • Products          │
                    │ • Customers         │
                    │ • Returns           │
                    │ • Stores            │
                    │ • Date              │
                    └──────────┬──────────┘
                               │
                               ▼
                    ┌─────────────────────┐
                    │       SILVER        │
                    │ Cleaned & Joined    │
                    │                     │
                    │ • Sales Information  │
                    └──────────┬──────────┘
                               │
                               ▼
                    ┌─────────────────────┐
                    │        GOLD         │
                    │ Business Analytics  │
                    │                     │
                    │ • Gold Items        │
                    └─────────────────────┘
```

---

## 🛠️ Tech Stack

| Technology       | Purpose                                  |
| ---------------- | ---------------------------------------- |
| **dbt**          | Data transformation and data modeling    |
| **Databricks**   | Cloud data platform and execution engine |
| **Delta Lake**   | Reliable storage layer                   |
| **SQL**          | Data transformation                      |
| **Jinja**        | Dynamic SQL generation                   |
| **dbt Macros**   | Reusable transformation logic            |
| **Git & GitHub** | Version control                          |
| **YAML**         | dbt configuration, sources and tests     |

---

## 📂 Project Structure

```text
anshu_dbt_project/
│
├── analyses/
│   ├── 1_explore.sql
│   ├── jinja-1.sql
│   ├── jinja-2.sql
│   ├── jinja-3.sql
│   ├── query_macro.sql
│   └── target_variable.sql
│
├── macros/
│   ├── generate_schema.sql
│   └── multiply.sql
│
├── models/
│   │
│   ├── bronze/
│   │   ├── bronze_customer.sql
│   │   ├── bronze_date.sql
│   │   ├── bronze_product.sql
│   │   ├── bronze_returns.sql
│   │   ├── bronze_sales.sql
│   │   ├── bronze_store.sql
│   │   └── properties.yml
│   │
│   ├── silver/
│   │   └── silver_sales_info.sql
│   │
│   ├── gold/
│   │   └── source_gold_items.sql
│   │
│   └── source/
│       └── sources.yml
│
├── seeds/
│   └── lookup.csv
│
├── snapshots/
│   └── gold_items.yml
│
├── tests/
│   ├── generic/
│   │   └── generic_non_negative.sql
│   └── non_negative_test.sql
│
├── dbt_project.yml
├── README.md
└── .gitignore
```

---

# 🥉 Bronze Layer

The Bronze layer contains the initial/raw data models.

Models include:

* `bronze_customer`
* `bronze_date`
* `bronze_product`
* `bronze_returns`
* `bronze_sales`
* `bronze_store`

The objective of this layer is to bring source data into the dbt environment with minimal transformation while providing a structured foundation for downstream models.

---

# 🥈 Silver Layer

The Silver layer contains cleaned and transformed data.

Example model:

```text
silver_sales_info
```

This model demonstrates:

* Joining multiple Bronze models
* Using `ref()`
* Calculated columns
* Aggregations
* `GROUP BY`
* `ORDER BY`
* Reusable Jinja macros

Example:

```sql
{{ multiply('unit_price', 'quantity') }}
```

This allows repeated SQL logic to be centralized inside a dbt macro.

---

# 🥇 Gold Layer

The Gold layer contains business-oriented datasets designed for analytics and reporting.

Example:

```text
source_gold_items
```

The Gold layer is intended to provide simplified datasets that can be consumed by downstream analytics and reporting tools.

---

# 🔗 dbt Sources

Sources are defined using YAML configuration.

Example:

```yaml
sources:
  - name: bronze
    schema: bronze
```

Sources allow dbt to document and reference tables that exist outside dbt models.

They can be referenced using:

```sql
{{ source('bronze', 'table_name') }}
```

---

# 🔄 dbt Models

dbt models are primarily SQL files that represent transformations.

For example:

```sql
SELECT
    sales_id,
    customer_sk,
    product_sk,
    gross_amount
FROM {{ ref('bronze_sales') }}
```

The `ref()` function creates dependencies between dbt models and allows dbt to automatically build models in the correct order.

---

# 🧩 Jinja

This project also demonstrates **Jinja templating in dbt**.

Jinja allows SQL to become dynamic and reusable.

Examples include:

```jinja
{{ ref('bronze_sales') }}
```

and:

```jinja
{{ multiply('unit_price', 'quantity') }}
```

Jinja is used throughout the project to reduce repetitive SQL and dynamically generate queries.

---

# ♻️ dbt Macros

Reusable SQL logic is implemented using dbt macros.

Example macro:

```text
macros/multiply.sql
```

Conceptually:

```jinja
{% macro multiply(column1, column2) %}
    {{ column1 }} * {{ column2 }}
{% endmacro %}
```

It can then be reused inside models:

```jinja
{{ multiply('unit_price', 'quantity') }}
```

This improves code reuse and maintainability.

---

# 🌱 dbt Seeds

The project contains a seed file:

```text
seeds/lookup.csv
```

Seeds allow static CSV data to be loaded into the data warehouse using:

```bash
dbt seed
```

---

# 🧪 Data Quality Tests

The project includes dbt tests to validate data quality.

Examples include:

* Non-negative value validation
* Generic tests
* Model/schema tests

Tests can be executed using:

```bash
dbt test
```

Testing helps identify invalid or unexpected data before it reaches downstream analytics.

---

# 📸 dbt Snapshots

Snapshots are used to maintain historical versions of records when source data changes.

They are useful for implementing **Slowly Changing Dimension Type 2 (SCD Type 2)** patterns.

Snapshots can be executed using:

```bash
dbt snapshot
```

---

# ⚙️ Common dbt Commands

### Install dependencies

```bash
dbt deps
```

### Check project configuration

```bash
dbt debug
```

### Parse the project

```bash
dbt parse
```

### Compile SQL

```bash
dbt compile
```

### Run all models

```bash
dbt run
```

### Run a specific model

```bash
dbt run --select silver_sales_info
```

### Run a specific layer

```bash
dbt run --select models/silver
```

### Run tests

```bash
dbt test
```

### Load seeds

```bash
dbt seed
```

### Run snapshots

```bash
dbt snapshot
```

### Generate documentation

```bash
dbt docs generate
```

### View documentation

```bash
dbt docs serve
```

---

# 🔐 Configuration & Security

Connection credentials are stored separately in:

```text
~/.dbt/profiles.yml
```

Sensitive files such as:

```text
profiles.yml
.env
.venv/
target/
logs/
```

are excluded from version control using `.gitignore`.

**No database credentials or access tokens should be committed to GitHub.**

---

# 📊 Key dbt Concepts Demonstrated

This project demonstrates practical usage of:

* [x] dbt Models
* [x] Bronze / Silver / Gold architecture
* [x] dbt Sources
* [x] `ref()`
* [x] Jinja
* [x] dbt Macros
* [x] Seeds
* [x] Data Quality Tests
* [x] Generic Tests
* [x] Snapshots
* [x] SCD Type 2 concepts
* [x] Model dependencies
* [x] YAML configuration
* [x] Git version control
* [x] Databricks integration
* [x] Delta Lake

---

# 🎯 Project Objectives

The main objectives of this project are to:

1. Build a structured data transformation pipeline using dbt.
2. Implement a Bronze → Silver → Gold architecture.
3. Practice SQL transformations using Databricks.
4. Use Jinja and macros to create reusable SQL logic.
5. Implement data quality testing.
6. Understand dbt sources, seeds and snapshots.
7. Maintain the project using Git and GitHub.
8. Develop skills applicable to real-world Data Engineering workflows.

---

# 👨‍💻 Author

**Anshu Gupta**

Aspiring Data Engineer | SQL | Python | Spark | Databricks | dbt | AWS

GitHub:
https://github.com/anshu02042002

---

## ⭐ If you find this project useful

Feel free to explore the repository, raise issues, or suggest improvements.
