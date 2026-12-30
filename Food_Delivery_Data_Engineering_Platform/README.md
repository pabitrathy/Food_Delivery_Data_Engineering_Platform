# Food Delivery Data Engineering Platform

An end-to-end Data Engineering project built using Microsoft Azure, Azure Data Factory, Azure Data Lake Storage Gen2, Azure SQL Database and Azure Databricks.

## Project Overview

This project demonstrates how data from a food delivery platform can be ingested, stored, transformed and prepared for analytical reporting using a modern Azure Data Engineering architecture.

The project follows the **Medallion Architecture**, consisting of Bronze, Silver and Gold data layers.

The initial implementation uses full-load processing. Incremental data ingestion and transformation using SQL Server Change Tracking and watermark management are planned as the next development phase.

## Architecture

Azure SQL Database → Azure Data Factory → Azure Data Lake Storage Gen2 → Azure Databricks (Bronze → Silver → Gold) → Analytical Reporting

## Technologies Used

- **Azure SQL Database:** Stores the source food delivery data.
- **Azure Data Factory (ADF):** Orchestrates data ingestion from the source database.
- **Azure Data Lake Storage Gen2 (ADLS):** Stores raw data files.
- **Azure Databricks:** Performs data processing and transformation using PySpark.
- **Delta Lake:** Stores processed data in Delta format.
- **Unity Catalog:** Organizes and manages Databricks data objects.
- **SQL Server Change Tracking:** Configured to identify source data changes.
- **GitHub:** Stores project notebooks, SQL scripts and documentation.

## Source Data

The project contains seven source tables:

1. Customers
2. Restaurants
3. Cuisines
4. Items
5. Orders
6. Order Items
7. Restaurant Cuisines

The source dataset contains approximately **119,060 records**.

## Data Processing

### 1. Data Ingestion – Bronze Layer

- Ingested source data from Azure SQL Database using Azure Data Factory.
- Stored raw CSV files in Azure Data Lake Storage Gen2.
- Loaded the raw files into Databricks.
- Created Bronze Delta tables.

### 2. Data Transformation – Silver Layer

- Cleaned and transformed source data using PySpark.
- Handled missing and invalid values.
- Performed data validation and quality checks.
- Converted columns into appropriate data types.
- Stored the transformed data as Silver Delta tables.

### 3. Analytical Transformation – Gold Layer

- Created analytical tables from the Silver layer.
- Prepared transformed data for business analysis and reporting.
- Executed Gold validation checks.

## Incremental Processing – Next Development Phase

The next phase will extend the existing full-load implementation to support incremental processing.

Planned functionality:

- SQL Server Change Tracking for identifying inserted, updated and deleted records.
- Watermark management to track the last successfully processed version.
- Incremental extraction using Azure Data Factory.
- Delta Lake MERGE operations for inserting and updating records.
- Incremental transformations across Bronze, Silver and Gold layers.
- Scheduled daily pipeline execution.

## Repository Structure

```text
Food_Delivery_Data_Engineering_Platform/
│
├── notebooks/
│   ├── 01_bronze_ingestion.ipynb
│   ├── 02_silver_transformation.ipynb
│   ├── 03_gold_transformation.ipynb
│   └── 04_gold_validation.ipynb
│
├── sql/
│   ├── README.md
│   ├── 01_create_source_tables.sql
│   ├── 02_enable_change_tracking.sql
│   └── 03_create_and_seed_watermark.sql
│
├── screenshots/
│
└── README.md
```

## Project Status

- [x] Azure SQL source database setup
- [x] Azure Data Factory full-load ingestion
- [x] ADLS raw data storage
- [x] Bronze layer implementation
- [x] Silver layer implementation
- [x] Gold layer implementation
- [x] Gold validation notebook execution
- [x] SQL Server Change Tracking configuration
- [x] Watermark table setup
- [ ] Incremental ingestion implementation
- [ ] Incremental Bronze, Silver and Gold processing
- [ ] Daily scheduled incremental pipeline
- [ ] Final incremental testing and validation

## Security

No passwords, access keys, connection strings containing secrets or private customer information should be committed to this repository.

## Author

Food Delivery Data Engineering Portfolio Project

Built to demonstrate practical Data Engineering skills using Microsoft Azure and PySpark.
