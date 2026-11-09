# World Layoffs Data Cleaning Project

## Project Overview
This project focuses on cleaning and transforming a global layoffs dataset using MySQL. The objective is to improve data quality, consistency, and reliability before analysis.

## Tools & Technologies
- MySQL
- SQL
- Window Functions
- ROW_NUMBER()
- Self-Joins
- Data Standardisation
- Date Conversion
- NULL Handling

## Data Cleaning Steps

1. **Staging:** Created a staging table to preserve the original dataset.
2. **Duplicate Removal:** Identified duplicate records using ROW_NUMBER().
3. **Standardisation:** Cleaned company names and standardised industry and country values.
4. **Date Conversion:** Converted text-based dates into SQL DATE format.
5. **NULL Handling:** Used self-joins to populate missing industry information where matching records were available.
6. **Final Cleanup:** Removed unusable records and temporary helper columns.

## Repository Files
- `World-Layoffs-Cleaning-Project.sql` – SQL cleaning script.
- `layoffs.csv` – Original dataset (include only if uploaded).

## How to Run
1. Import the original dataset into MySQL.
2. Open the SQL script.
3. Execute the statements in sequence.
4. Verify the cleaned dataset.

## Author
Mayank Sanjay Kulkarni
