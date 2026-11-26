# From EMS Data to Patient Outcome

### Database Engineering & Healthcare Analytics

University of North Carolina at Charlotte | HCIP 6160 | November 2026

## Project Overview

This collaborative project focused on transforming a large-scale healthcare dataset into a structured relational database to analyze Emergency Medical Services (EMS) patient outcomes.

Our four-member team cleaned, transformed, and organized 851,740 de-identified EMS trauma encounters into a six-table MySQL relational database using Third Normal Form (3NF) principles.

The project combined data engineering, database management, SQL development, and healthcare analytics to examine factors associated with patient survival and mortality.

## Project Highlights

- 851,740 EMS trauma encounters
- 6 interconnected relational database tables
- Third Normal Form (3NF) database architecture
- 100% reported referential integrity
- Zero unmatched foreign-key references
- Healthcare mortality and survival analysis
- Large-scale data cleaning and transformation

## Technologies & Technical Skills

| Technology | Application |
| --- | --- |
| Python | Data preprocessing |
| Pandas | Data cleaning and transformation |
| SQL | Data querying and analysis |
| MySQL | Relational database management |
| MySQL Workbench | Database development |
| Jupyter Notebook | Data preparation |
| Matplotlib | Data visualization |
| Database Normalization | Third Normal Form (3NF) |
| ETL | Data preparation, transformation, and loading |

## My Contributions — Kristin Pondexter

I contributed to multiple stages of the database engineering and analytics lifecycle, including data cleaning, database organization, SQL development, healthcare data analysis, and project documentation.

### Data Cleaning & Preparation

- Cleaned and preprocessed a large-scale healthcare dataset containing 851,740 EMS trauma encounters.
- Used Python and Pandas as part of the collaborative data preparation process.
- Prepared raw healthcare data for integration into a MySQL relational database.
- Supported data quality, accuracy, and consistency throughout the preprocessing phase.

[View Data Cleaning Notebook](./data_cleaning.ipynb)

### Database Engineering & Organization

- Organized healthcare data into a six-table relational database schema.
- Applied Third Normal Form (3NF) principles to reduce data redundancy and improve data consistency.
- Contributed to structuring demographic, incident, injury, physiology, transport, and encounter data.
- Supported the organization of related data through primary and foreign key relationships.

### SQL Development & Data Analysis

- Developed SQL queries using joins, CASE statements, filtering, conditional logic, and aggregate functions.
- Analyzed 30-day mortality across racial and ethnic groups.
- Evaluated 30-day patient survival by Advanced Life Support (ALS) status.
- Examined the association between systolic blood pressure and 30-day patient mortality.
- Interpreted analytical results to identify healthcare outcome trends.

[View My SQL Queries](./05_kristin_analytical_queries.sql)

### Project Documentation & Communication

- Contributed to documenting the dataset structure, data sources, and project methodology.
- Presented the project introduction and dataset overview.
- Communicated technical concepts and analytical findings.

## Database Architecture

The relational database was organized using Third Normal Form (3NF) to improve data integrity, reduce redundancy, and support efficient querying.

The central EMS_Encounter table connects five related tables:

- Demographic
- Incident
- Injury
- Physiology
- Transport

### Entity Relationship Diagram (ERD)

![Entity Relationship Diagram](./erd.png)

The final project report documented zero unmatched foreign-key references across the five dimension relationships.

## Data Engineering Workflow

1. Source data collection
2. Data cleaning and preprocessing using Python
3. Data transformation and preparation
4. MySQL staging table creation
5. Relational database schema development
6. Database normalization
7. Data loading and integration
8. SQL query development
9. Data quality and referential integrity validation
10. Healthcare data analysis and visualization

## Data Visualizations & Key Findings

### 1. Systolic Blood Pressure and 30-Day Mortality

![Blood Pressure and Mortality](./blood_pressure.png)

| Blood Pressure | 30-Day Mortality |
| --- | --- |
| Below 90 mmHg | 9.53% |
| At or above 90 mmHg | 2.50% |

Patients with systolic blood pressure below 90 mmHg demonstrated a higher observed 30-day mortality rate.

This analysis highlights the association between low systolic blood pressure and patient outcomes.

### 2. Advanced Life Support and Patient Survival

![ALS Survival Analysis](./als_survival.png)

| Treatment Group | 30-Day Survival |
| --- | --- |
| Advanced Life Support (ALS) | 96.59% |
| Non-ALS | 97.34% |

The analysis compared observed survival rates between patients receiving Advanced Life Support and those not receiving ALS.

Differences in patient severity and other confounding factors may influence these results.

### 3. Mortality Across Demographic Groups

![Demographic Mortality Analysis](./demographics.png)

This analysis examined differences in observed 30-day mortality rates across racial and ethnic groups.

The findings demonstrate the importance of further investigation into demographic differences in healthcare outcomes.

These comparisons were descriptive and unadjusted. They do not establish causation, treatment effectiveness, or the reasons for observed demographic differences.

All charts were recreated from aggregate results documented in the final project report.

## Project Files

| File | Description |
| --- | --- |
| [Data Cleaning Notebook](./data_cleaning.ipynb) | Python data cleaning and preprocessing |
| [Create Staging Table](./01_create_staging.sql) | Initial database staging |
| [Load Staging Data](./02_load_staging.sql) | CSV data import |
| [Create Relational Tables](./03_create_tables.sql) | Database schema development |
| [Load Relational Tables](./04_load_tables.sql) | Data transformation and integration |
| [My Analytical Queries](./05_kristin_analytical_queries.sql) | Individual SQL contributions |
| [Referential Integrity](./06_referential_integrity.sql) | Database validation |
| [Entity Relationship Diagram](./erd.png) | Relational database architecture |
| [Python Requirements](./requirements.txt) | Project dependencies |

## Data Source

The original dataset was obtained through UNC Dataverse.

[View Original Dataset](https://dataverse.unc.edu/dataset.xhtml?persistentId=doi:10.15139/S3/S3JO7X)

Raw healthcare data and individual patient-level outputs are not included in this repository.

## Reproduction Instructions

1. Obtain the original dataset under its applicable usage terms.
2. Install Python dependencies using `pip install -r requirements.txt`.
3. Run the data cleaning notebook.
4. Create a fresh local MySQL database.
5. Adjust the CSV file path in SQL script 02.
6. Execute SQL scripts 01–04 in numerical order.
7. Execute SQL scripts 05–06 for analysis and validation.

The SQL scripts contain DROP TABLE statements and should never be executed against a production database.

Additional categorical standardization may be required to reproduce the original results. The packaged scripts have not been independently executed against the original dataset.

## Skills Demonstrated

- Data Engineering
- Data Cleaning and Preprocessing
- Data Transformation
- ETL Fundamentals
- Relational Database Design
- Database Normalization
- Database Management
- SQL Development
- Data Quality and Validation
- Healthcare Analytics
- Data Visualization
- Technical Documentation
- Analytical Problem-Solving
- Team Collaboration

## Team Members

- Kristin Pondexter
- Kaylynn Francisco-Nelson
- Johanne Rigaud
- Gabriel Fuentes-Reyes

## Academic Information

- University: University of North Carolina at Charlotte
- Course: HCIP 6160
- Project: From EMS Data to Patient Outcome
- Completed: November 2026

## Disclaimer & Attribution

This collaborative project was completed for academic and educational purposes.

Shared database architecture and data cleaning code are attributed to the project team. Individual contributions are identified in the My Contributions section.

No raw healthcare data or patient-level records are included in this repository.

No reuse license is granted. Applicable dataset usage terms must be followed.
