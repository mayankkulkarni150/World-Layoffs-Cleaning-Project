-- DATA CLEANING PROJECT: LAYOFFS DATASET
-- Objective:Create a staging environment, remove duplicates, and standardise data, null value or blank value.

SELECT*
FROM layoffs;

-- 1. INITIAL STAGING: Copy structure and move raw data
CREATE TABLE layoff_stage LIKE layoffs;


INSERT INTO layoff_stage 
SELECT * FROM layoffs;




-- 2. DUPLICATE REMOVAL: Create a secondary table to filter row numbers
CREATE TABLE `layoff_stage2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


INSERT INTO layoff_stage2
SELECT *,
       ROW_NUMBER() OVER (
           PARTITION BY company, location, industry, total_laid_off, `date`, 
                        stage, country, funds_raised_millions
       ) AS row_num
FROM layoff_stage;


-- Remove rows where row_num > 1 (Duplicates)
DELETE FROM layoff_stage2 
WHERE row_num > 1;



-- 3. DATA STANDARDISATION: Clean strings and fix formatting
-- Trim whitespace from Company names
UPDATE layoff_stage2
SET company = TRIM(company);


-- Group all variants of 'Crypto' into one industry name
UPDATE layoff_stage2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';


-- Fix Country names (specifically trailing dots in 'United States.')
UPDATE layoff_stage2
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States%';


-- Convert string Date to actual SQL DATE format
UPDATE layoff_stage2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');


ALTER TABLE layoff_stage2
MODIFY COLUMN `date` DATE;



-- 4. NULL HANDLING: Populate missing industry data via self-join
-- First, ensure empty strings are treated as NULL
UPDATE layoff_stage2
SET industry = NULL
WHERE industry = '';



-- Match companies with the same location to fill their missing industry
UPDATE layoff_stage2 AS T1 
JOIN layoff_stage2 AS T2
    ON T1.company = T2.company
    AND T1.location = T2.location
SET T1.industry = T2.industry    
WHERE T1.industry IS NULL 
  AND T2.industry IS NOT NULL;


-- 5. FINAL CLEANUP: Remove unusable records and helper columns
-- Delete rows that provide no data on layoffs
DELETE FROM layoff_stage2
WHERE total_laid_off IS NULL 
  AND percentage_laid_off IS NULL;

-- Remove the row_num column used for deduplication
ALTER TABLE layoff_stage2
DROP COLUMN row_num;


-- 6. VERIFY RESULTS
SELECT * 
FROM layoff_stage2; 

			