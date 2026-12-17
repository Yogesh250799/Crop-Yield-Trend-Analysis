![Crop Yield dashboard](crop-yield-dashboard.jpg)

# Crop Yield Trend Analysis

## Overview
A SQL and Power BI capstone for comparing crop production and yield across crops, seasons and regions. The repository contains a SQL script, a Power BI report file and a model-design document.

## Data
The model-design document names `crop_yield.csv` as the source input. That CSV is not included in this repository, so the analysis cannot be rerun from the repository contents alone. The SQL script queries a `crop_yield` table with fields including crop, crop year, season, state, area, production, yield, fertilizer and pesticide.

## How it was built
`Capstone Project.sql` creates the `CY_Capstone` database and contains queries for crop and season comparisons, production, yield, cultivated area, input use and crop rankings. The model-design document describes a single-table Power BI model, measures for total production, average yield and cultivated area, and charts and filters for comparing crops and years. The `.pbix` report and the design PDF are included in the repository.

## What the dashboard shows

A single page: five KPI cards across the top, the charts below them, and the detail table and filters on the right.

- **KPI cards:** total area, total production, average yield, total fertilizer and total pesticide for the whole dataset.
- **Production, pesticide and fertilizer by state** (bar chart): how the states compare on all three measures.
- **Yield against fertilizer** and **yield against pesticide** (two scatter charts, one point per crop): whether heavier input use lines up with higher yield.
- **Annual rainfall and yield by season** (scatter): yield plotted against rainfall and coloured by season.
- **Yield by season** (pie): how total yield splits across Whole Year, Kharif, Rabi, Summer, Winter and Autumn.
- **Average yield by crop year** (line): the trend across the crop years in the data, 1997 to 2018.
- **Crop table:** crop, state, season and crop year for each row.
- **Slicers:** state and crop, which filter the whole page.

## Questions explored
- How do production and average yield vary by crop, season and state?
- Which crops rank highest in yield, and which are the top producers within each season?
- How do fertilizer and pesticide use compare with yield?
- What rows or fields are missing from the SQL table?

## Findings
The model-design document reports that yield efficiency and crop type matter alongside cultivated area, and that commercial and plantation crops have higher productivity than food grains. The source CSV and saved SQL result tables are not in the repository, so those statements cannot be independently reproduced from the committed files. No numerical results are claimed here.

## Impact
The documented goal is to support crop selection and planning by making crop production, yield and resource use easier to compare.

## Tools
- SQL
- Power BI
