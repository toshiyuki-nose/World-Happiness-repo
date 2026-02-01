-- world_happiness_all
-- Purpose:
--   Create a view that combines all yearly world happiness tables (2015-2024)
-- Source:
--   Kaggle: World Happiness 2015-2024 Dataset
-- ============================================================================
CREATE OR REPLACE VIEW world_happiness.world_happiness_all AS
    SELECT * FROM world_happiness.world_happiness_2015
UNION ALL
    SELECT * FROM world_happiness.world_happiness_2016
UNION ALL
    SELECT * FROM world_happiness.world_happiness_2017
UNION ALL
    SELECT * FROM world_happiness.world_happiness_2018
UNION ALL
    SELECT * FROM world_happiness.world_happiness_2019
UNION ALL
    SELECT * FROM world_happiness.world_happiness_2020
UNION ALL
    SELECT * FROM world_happiness.world_happiness_2021
UNION ALL
    SELECT * FROM world_happiness.world_happiness_2022
UNION ALL
    SELECT * FROM world_happiness.world_happiness_2023
UNION ALL
    SELECT * FROM world_happiness.world_happiness_2024;


-- Check the view
SELECT year, count(*) 
FROM world_happiness.world_happiness_all
GROUP BY year
ORDER BY year;