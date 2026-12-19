# Automated E-Commerce Data Quality & Validation Pipeline

## Project Overview

This project focuses on assessing and improving the quality of an e-commerce orders dataset using Python, Pandas, and SQL.

The pipeline identifies duplicate order records, validates important data fields, checks financial consistency, and generates reports to summarise data quality issues.

## Objectives

- Identify duplicate Order IDs and exact duplicate records.
- Validate customer, pricing, quantity, date, and shipping fields.
- Verify financial calculations and discount consistency.
- Perform data validation using both Python and SQL.
- Generate an error audit report and a data quality summary.
- Produce a cleaned dataset after removing exact duplicate rows.

## Tools & Technologies

- Python
- Pandas
- SQL
- SQLite
- Google Colab
- CSV

## Dataset

- Original records: 2,000
- Columns: 23
- Data type: E-commerce order records

## Data Quality Checks

The project includes checks for:

- Duplicate Order IDs
- Missing Customer IDs
- Invalid or zero unit prices
- Invalid order dates
- Negative quantities
- Invalid discount percentages
- Invalid review scores
- Negative final amounts
- Invalid shipping days
- Incorrect total amounts
- Incorrect final amounts
- Weekday and season consistency
- Discount amount consistency

## Results

A total of 14 data quality checks were performed.

- Passed checks: 13
- Failed checks: 1
- Duplicate Order ID occurrences detected: 20
- Exact duplicate rows removed: 20
- Original dataset size: 2,000 records
- Cleaned dataset size: 1,980 records
- Remaining exact duplicates: 0
- Remaining duplicate Order IDs: 0

The duplicate records were removed from a separate copy of the original dataset, preserving the original data.

## Project Files

- `Ecommerce_Data_Quality_Validation.ipynb` – Python analysis and validation notebook
- `Ecommerce_2000.csv` – Original dataset
- `Ecommerce_Cleaned_Data.csv` – Cleaned dataset
- `Ecommerce_Error_Audit_Report.csv` – Duplicate record audit
- `Ecommerce_Data_Quality_Summary.csv` – Summary of validation results
- `SQL_Validation_Queries.sql` – SQL validation queries

## Conclusion

The project demonstrates a practical approach to e-commerce data quality assessment using Python and SQL. It identifies duplicate records, validates data consistency, generates audit reports, and produces a cleaned dataset for further analysis.