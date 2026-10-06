CREATE DATABASE CY_Capstone;
use cy_capstone;

-- View all records
select * from crop_yield;

-- Count total rows
select count(*) from crop_yield;

-- List all unique crops
select distinct crop from crop_yield;

-- List all unique seasons
select distinct season from crop_yield;

-- Find rows with missing or null values
SELECT *
FROM crop_yield
WHERE State IS NULL
   OR Crop IS NULL
   OR Season IS NULL
   OR Crop_Year IS NULL
   OR Area IS NULL
   OR Production IS NULL
   OR Yield IS NULL
   OR Fertilizer IS NULL
   OR Pesticide IS NULL
   OR Annual_Rainfall IS NULL;

-- Total area cultivated in Assam
select sum(area) as Total_area from crop_yield where state = 'Assam';

select sum(area) as Total_area from crop_yield;

-- Total production by crop
select crop,season,state, sum(production) as Total_production
from crop_yield
group by crop,season,state
order by Total_production desc;

select sum(production) from crop_yield;

-- Average yield per crop
select crop,avg(yield) as Avg_yield
from crop_yield
group by crop
order by Avg_yield desc;

select avg(production)/avg(area) as Avg_yield from crop_yield;

-- Total fertilizer usage by crop
select crop,sum(fertilizer) as Total_fert
from crop_yield
group by crop
order by Total_fert desc;

select sum(fertilizer) as Total_Fertilizer from crop_yield;

-- Total pesticide usage by crop
select crop,sum(pesticide) as Total_pest
from crop_yield
group by crop 
order by Total_pest desc;

select sum(pesticide) as Total_Pesticide from crop_yield;

-- Top 5 crops by yield
select crop,yield from crop_yield
order by yield desc
limit 5;

-- Crops with yield below 0.5
select crop,yield
from crop_yield
where yield < 0.5;

-- Crops grown in multiple seasons
select crop,count(distinct season) as Count_season from crop_yield
group by crop
having count(season) > 1;

select distinct season from crop_yield where crop = 'Arhar/tur';

-- Correlation check: Fertilizer vs Yield
select crop,avg(fertilizer) as Avg_Fert,avg(yield) as Avg_yield from crop_yield
group by crop
order by Avg_fert desc
limit 10;

-- Correlation check: Pesticide vs Yield
select crop,avg(pesticide) as Avg_pest,avg(yield) as Avg_yield from crop_yield
group by crop 
order by Avg_yield desc;

-- Yield per hectare (Production ÷ Area)
select crop,crop_year,season,(production/area) as Yield_per_hectare
from crop_yield
order by Yield_per_hectare desc;

select crop,avg(production/area) as Yield_per_hectare
from crop_yield
group by crop
order by Yield_per_hectare desc;

-- Season-wise average yield
select season,avg(Yield) as Avg_yield
from crop_yield
group by season
order by Avg_yield desc;

-- Identify most resource-intensive crop (highest fertilizer + pesticide)
select crop,(fertilizer + pesticide) as Intensive_crop
from crop_yield
order by Intensive_crop desc
limit 1;

-- Top 3 Crops by Production in Each Season
SELECT season, crop, SUM(production) AS total_production
FROM crop_yield
GROUP BY season, crop
ORDER BY season, total_production DESC
LIMIT 3;