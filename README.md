# World Layoffs Data Cleaning Project

## Project Overview
This project involves a comprehensive data cleaning process on a raw dataset containing world layoffs. The goal was to transform "dirty" data into a usable format for analysis, ensuring data quality and reliability.

##  Skills & Tools Used
- **SQL (MySQL)**
- **Advanced Techniques**: Window Functions (`ROW_NUMBER`), CTEs, Self-Joins, Data Standardisation
- **Data Transformation**: String manipulation, Date formatting, Null handling

##  Data Cleaning Steps
1. **Staging**: Created a secondary table to preserve raw data.
2. **Duplicate Removal**: Identified and removed duplicate records using `ROW_NUMBER()` and CTEs.
3. **Standardisation**: 
   - Trimmed whitespace from company names.
   - Standardised inconsistent industry names (e.g., merging "Crypto" variations).
   - Fixed country name formatting.
4. **Date Conversion**: Converted text-based dates into standard `DATE` format.
5. **Null Management**: Handled missing values by populating `industry` data using self-joins.
6. **Final Cleanup**: Removed unusable rows and dropped temporary helper columns.

## How to Use
1. Clone the repository.
2. Import the `layoffs.csv` into your SQL environment.
3. Run the `data_cleaning_layoffs.sql` script.

