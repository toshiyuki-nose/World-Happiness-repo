-- SQL script to copy data into the world_happiness_2015 table
-- Make sure the path to the CSV file is correct
-- Adjust the path as necessary for your environment
COPY world_happiness.world_happiness_2015
FROM 'E:/Analytics/World-Happiness-repo/dataset/processed/world_happiness_2015_std.csv'
WITH (FORMAT csv, HEADER true);
