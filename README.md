# Weather End-to-End Analytics System

## Project Overview

This project builds an end-to-end weather analytics system using Open-Meteo, Apache Airflow, Snowflake, dbt, and Tableau. The system collects historical weather data for two cities, stores raw data in Snowflake, transforms the data into analytics-ready tables using dbt, and visualizes the final results through an interactive Tableau dashboard.

The project demonstrates a complete analytics workflow:
- **Airflow** orchestrates ETL and ELT workflows
- **Snowflake** stores raw and transformed data
- **dbt** performs modeling, testing, and snapshotting
- **Tableau** provides interactive dashboard visualization

## Project Objectives

The main objectives of this project are:
1. Ingest daily weather data for at least two cities using Airflow
2. Store raw weather observations in Snowflake
3. Transform raw weather data into analytics-ready models using dbt
4. Validate transformed data with dbt tests
5. Preserve transformed history using dbt snapshots
6. Visualize weather trends and comparisons in Tableau

## Tech Stack

- Open-Meteo API
- Apache Airflow
- Snowflake
- dbt
- Tableau

## Repository Structure

```text
WEATHER_END_TO_END/
├── dags/
│   ├── weather2city_etl.py
│   └── weather_dbt_lab2.py
├── dbt/
│   ├── dbt_project.yml
│   ├── models/
│   │   ├── sources.yml
│   │   ├── schema.yml
│   │   ├── analytics/
│   │   │   └── weather_daily_metrics.sql
│   │   └── transform/
│   │       └── stg_weather_data.sql
│   ├── snapshots/
│   │   └── snapshot_weather_daily_metrics.sql
│   ├── tests/
│   │   └── test_city_date_unique.sql
│   └── profiles.yml
├── figures/
│   ├── airflow1.png
│   ├── airflow2.png
│   ├── airflow3.png
│   ├── airflow4.png
│   ├── dbtrun.png
│   ├── dbttest.png
│   ├── dbtsnap.png
│   ├── visualization1.png
│   ├── visualization2.png
│   └── visualization3.png
└── report/
    └── Lab2_IEEE_Report.pdf