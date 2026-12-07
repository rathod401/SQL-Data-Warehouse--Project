# 🏢 DATA WAREHOUSE PROJECT
## 📚 Project Folder Structure and Documentation

### 1. 📌 Project Overview

This project focuses on building a Data Warehouse using PostgreSQL. It integrates data from CRM and ERP source systems and processes it through three data warehouse layers:

- **Level 1 – 🥉** Stores raw source data.
- **Level 2 – 🥈** Cleans, standardizes, and transforms raw data.
- **Level 3 – 🥇** Stores business-ready data for reporting and analysis.

**🗄️ Database:** `data_warehouse`  
**⚙️ Database Management System:** PostgreSQL  
**📊 Project Type:** Data Warehouse and Business Intelligence

---

### 2. 📁 Main Project Directory

**📍 Root Directory:**

`E:\Data Analytics\SQL\SQL Data Analytics Project`

The project is organized into the following folders and SQL files:

```text
SQL Data Analytics Project/
│
├── 📂 Dataset/
│   ├── 📂 source_crm/
│   └── 📂 source_erp/
│
├── 📂 Scripts/
│   ├── 📂 LEVEL 1 Raw Data/
│   ├── 📂 LEVEL 2 Cleaned Standard Data/
│   └── 📂 LEVEL 3 Business ready data/
│
├── 📂 Setup/
│
├── 📄 Bussiness Insights.sql
│
└── 📄 Tables.sql
```

---

### 3. 📦 Dataset Directory

This folder contains the original CSV files received from the CRM and ERP source systems.

#### 3.1 🏢 CRM Source Data

**📂 Folder Path:**

`Dataset\source_crm\`

| File Name | Description |
|---|---|
| `cust_info.csv` | Customer information, including customer ID, name, marital status, gender, and creation date. |
| `prd_info.csv` | Product information, including product ID, product key, name, cost, product line, and effective dates. |
| `sales_details.csv` | Sales transaction details, including order number, customer, product, dates, sales amount, quantity, and price. |

#### 3.2 🏭 ERP Source Data

**📂 Folder Path:**

`Dataset\source_erp\`

| File Name | Description |
|---|---|
| `PRO_CAT.csv` | Product category, subcategory, and maintenance information. |
| `CUST_ADD_INFO.csv` | Additional customer information, including birth date and gender. |
| `LOC.csv` | Customer location and country information. |

---

### 4. 📜 Scripts Directory

This folder contains SQL scripts used to process data through the three data warehouse layers.

#### 4.1 🥉 Level 1 – Raw Data 

**🎯 Purpose:**
- Load raw data from CRM and ERP CSV files.
- Preserve source data without major transformations.
- Maintain the original source structure.
- Provide a foundation for subsequent data processing.

#### 4.2 🥈 Level 2 – Cleaned Standard Data

**🎯 Purpose:**
- Clean and standardize raw data.
- Remove duplicate records.
- Handle NULL and missing values.
- Standardize text values and date formats.
- Apply data quality checks.
- Transform data into a consistent structure.

#### 4.3 🥇 Level 3 – Business Ready Data

**📂 Folder Path:**

`Scripts\LEVEL 3 Business ready data\`

**🎯 Purpose:**
- Integrate cleaned CRM and ERP data.
- Create business-ready dimension tables.
- Create fact tables for analytical reporting.
- Establish relationships between dimensions and facts.
- Prepare data for business intelligence and reporting.

---

### 5. ⚙️ Setup Directory

This folder contains initial database configuration and environment setup scripts.

**📄 Recommended files:**

| File Name | Purpose |
|---|---|
| `01_create_database.sql` | Creates the Data Warehouse database. |
| `02_create_schemas.sql` | Creates Level 1, Level 2, and Level 3 schemas. |
| `03_verify_schemas.sql` | Verifies successful schema creation. |

---

### 6. 🗃️ Main SQL Files

#### 6.1 📋 Tables.sql

**🎯 Purpose:**

Contains SQL scripts for creating the required tables across the three data warehouse layers.

#### 6.2 📈 Bussiness Insights.sql

**🎯 Purpose:**

Contains SQL queries used to analyze business performance and generate meaningful insights.

**📊 Planned analytical areas:**

1. 📅 Sales Trend Analysis
2. 📈 Cumulative Sales Analysis
3. 🛍️ Product Performance Analysis
4. 📊 Category Contribution Analysis
5. 💰 Product Cost Segmentation
6. 👥 Customer Segmentation

---

### 7. 🔄 Data Warehouse Workflow

The overall data processing workflow follows this sequence:

| Stage | Schema | Main Activity |
|---|---|---|
| 📥 Source | CRM and ERP CSV files | Collect source data |
| 🥉 Level 1 | `level1` | Raw data ingestion |
| 🥈 Level 2 | `level2` | Data cleaning and standardization |
| 🥇 Level 3 | `level3` | Business-ready dimensional modelling |
| 📊 Analytics | SQL queries | Business analysis and insights |

---

### 8. 🚀 Project Execution Sequence

1. 🗄️ Create the PostgreSQL database.
2. 🏗️ Create the three schemas: `level1`, `level2`, and `level3`.
3. 📋 Create the required tables.
4. 📥 Load CRM and ERP CSV files into Level 1.
5. 🧹 Transform and clean the data into Level 2.
6. 🏆 Build dimension and fact tables in Level 3.
7. 📊 Execute business analysis queries.
8. ✅ Validate the results and document the insights.

---

### 9. 🎯 Project Objective

The primary objective of this project is to develop an end-to-end Data Warehouse solution using PostgreSQL, demonstrating practical skills in SQL, data ingestion, data cleaning, transformation, dimensional modelling, and business analysis.

The final output will provide structured and reliable data that can support business decision-making and future integration with BI tools such as Power BI.

---

⭐ **Project Focus:** SQL | PostgreSQL | Data Warehousing | ETL | Data Cleaning | Dimensional Modelling | Business Intelligence