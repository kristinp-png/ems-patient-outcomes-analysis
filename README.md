# From EMS Data to Patient Outcome

Graduate database engineering and healthcare analytics project | UNC Charlotte | HCIP 6160 | November 2026

## Overview
Our four-member team transformed 851,740 de-identified EMS trauma encounters into a six-table MySQL relational database designed around third normal form (3NF). The final report documented zero unmatched foreign-key references across the five dimension relationships.

## My contributions — Kristin Pondexter
I developed three SQL analyses using joins, filtering, conditional logic and aggregation:
- Q1: 30-day mortality by race and ethnicity.
- Q2.1: 30-day survival by Advanced Life Support (ALS) status.
- Q3.1: 30-day mortality by systolic blood pressure indicator.

[View my SQL queries](sql/05_kristin_analytical_queries.sql).

## Database architecture
![Team ERD](documentation/erd.png)

The central EMS_Encounter table links Demographic, Incident, Injury, Physiology and Transport.

## Selected results
![Blood pressure](visualizations/blood_pressure.png)
![ALS survival](visualizations/als_survival.png)
![Demographic mortality](visualizations/demographics.png)

These charts were recreated from aggregate results in the final report. The comparisons are descriptive and unadjusted; they do not establish causality or treatment effectiveness.

## Tools and workflow
Python / Pandas, Jupyter, MySQL, SQL, MySQL Workbench. Clean source CSV, import into staging, create normalized tables, populate tables, analyze and validate.

## Reproduction notes
1. Obtain the source data under its applicable terms: [UNC Dataverse dataset](https://dataverse.unc.edu/dataset.xhtml?persistentId=doi:10.15139/S3/S3JO7X). Verify the source version and terms before use.
2. Install Python dependencies with `pip install -r requirements.txt`. Run the notebook with the raw CSV in its working directory.
3. Use a fresh local MySQL database. Run SQL scripts 01–04 in order; adjust the cleaned CSV path in script 02 to your local path. Local infile must be enabled on trusted client/server only if required. Scripts contain DROP TABLE statements; never run against production data.
4. Run scripts 05–06 for analysis and validation. The report describes additional categorical standardization not fully captured in the supplied scripts, so exact reproduction may require those steps.

No raw data or record-level outputs are included. Scripts were reorganized for portfolio presentation but not executed against the original dataset during packaging.

## Team and attribution
Kaylynn Francisco-Nelson, Kristin Pondexter, Johanne Rigaud, Gabriel Fuentes-Reyes. Shared database and cleaning code are team work; individual queries are identified above. No reuse license is granted here. Obtain team permission and verify dataset terms before public release.
