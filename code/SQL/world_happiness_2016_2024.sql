-- ============================================================================
-- World Happiness Report (2016-2024)
-- Purpose:
--   1. Create yearly tables from template (2015)
--   2. Bulk COPY processed CSV into PostgreSQL
-- Source:
--   Kaggle: World Happiness 2015-2024 Dataset
-- ============================================================================


-- Copy data into yearly tables from processed CSVs
-- 1. Create tables for 2016-2024 
DO $$ DECLARE y int;

csv_path text;

BEGIN FOR y IN 2015..2024 LOOP 
-- 1. Create tables for 2016-2024 (LIKE 2015)
EXECUTE format(
    'CREATE TABLE IF NOT EXISTS world_happiness.world_happiness_%s
         (LIKE world_happiness.world_happiness_2015 INCLUDING ALL);',
    y
);

-- 2. Set CSV path for each year
csv_path := 'E:/Analytics/World-Happiness-repo/dataset/processed/world_happiness_' || y || '_std.csv';

-- 3. COPY processed CSV into each yearly table
EXECUTE format(
    'COPY world_happiness.world_happiness_%s
         FROM %L
         WITH (FORMAT csv, HEADER true);',
    y,
    csv_path
);

END LOOP;

END $$;



--Check
SELECT 2015 AS year, count(*) FROM world_happiness.world_happiness_2015
UNION ALL
SELECT 2016, count(*) FROM world_happiness.world_happiness_2016
UNION ALL
SELECT 2017, count(*) FROM world_happiness.world_happiness_2017
UNION ALL
SELECT 2018, count(*) FROM world_happiness.world_happiness_2018
UNION ALL
SELECT 2019, count(*) FROM world_happiness.world_happiness_2019
UNION ALL
SELECT 2020, count(*) FROM world_happiness.world_happiness_2020
UNION ALL
SELECT 2021, count(*) FROM world_happiness.world_happiness_2021
UNION ALL
SELECT 2022, count(*) FROM world_happiness.world_happiness_2022
UNION ALL
SELECT 2023, count(*) FROM world_happiness.world_happiness_2023
UNION ALL
SELECT 2024, count(*) FROM world_happiness.world_happiness_2024;