--- SQL script to create the world_happiness_2015 table
create table world_happiness.world_happiness_2015 (
  ranking integer
  , country text not null
  , regional_indicator text
  , happiness_score numeric(10, 4)
  , gdp_per_capita numeric(10, 4)
  , social_support numeric(10, 4)
  , healthy_life_expectancy numeric(10, 4)
  , freedom_to_make_life_choices numeric(10, 4)
  , generosity numeric(10, 4)
  , perceptions_of_corruption numeric(10, 4)
  , year smallint
  , primary key (country)
);

--- Remove NOT NULL constraint from regional_indicator
ALTER TABLE world_happiness.world_happiness_2015
ALTER COLUMN regional_indicator DROP NOT NULL;