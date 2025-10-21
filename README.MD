 ETL BikeWeather Pipeline

> **Project Type:** Data Engineering & Orchestration  
> **Specialization:** End-to-End ETL Pipeline for Urban Mobility Analytics  
> **Tech Stack:** Python • PySpark • Apache Airflow • PostgreSQL • Docker • YAML • pgAdmin  

---

##  Overview

The **ETL BikeWeather Pipeline** is a production-grade data engineering project designed to automate the ingestion, transformation, and loading of bike-sharing and weather data into a PostgreSQL data warehouse.  

The project demonstrates how to integrate multiple data sources using **PySpark** within a **Dockerized environment**, orchestrated through **Apache Airflow**, with all configurations managed via **YAML** files for scalability and maintainability.

It showcases the full lifecycle of a modern data pipeline — from raw API extraction to structured analytical storage — and provides a reusable template for real-world data engineering systems.

---

##  Objective

The primary goal is to **build an automated, containerized ETL system** that:

- Fetches live **bike-sharing data** and **weather conditions**
- Cleans, transforms, and enriches the datasets using **PySpark**
- Loads processed data into **PostgreSQL fact and dimension tables**
- Is orchestrated, monitored, and scheduled using **Apache Airflow**
- Delivers analytics-ready data for dashboards and forecasting

---

##  Business Context — *OptiRide Mobility Analytics*

OptiRide is a New York-based mobility startup focused on improving urban transport efficiency through data analytics.  
Its operations depend on accurate, timely insights about bike availability, demand patterns, and the influence of weather on ridership.  

Previously, OptiRide relied on manual scripts, which were error-prone and hard to scale.  
This ETL pipeline introduces automation, reliability, and scalability — allowing the company to make faster, data-driven decisions.

---

## ⚙️ Tech Stack Summary

| Category | Tools Used |
|-----------|------------|
| **Languages** | Python, PySpark |
| **Orchestration** | Apache Airflow |
| **Database / Storage** | PostgreSQL, Parquet |
| **Containerization** | Docker |
| **Configuration** | YAML |
| **Visualization / Admin** | pgAdmin |
| **Development Environment** | VS Code |

---

### Before Automation
- Stand-alone Python scripts triggered manually  
- No centralized scheduling or monitoring  
- Inconsistent data refreshes  

**Key Components:**
- Airflow DAG orchestrates ETL stages automatically  
- PySpark handles transformations and joins  
- PostgreSQL stores analytics data (fact/dimension schema)  
- Docker ensures reproducibility across environments  

---

### **1️⃣ Extraction**
- Pulls data from:
  - **CitiBike System API** → Station availability, IDs, locations, dock counts  
  - **Open-Meteo Weather API** → Temperature, precipitation, wind speed  
- Stores raw JSON into the `data/raw` directory

### **2️⃣ Transformation**
- Runs PySpark jobs inside Docker  
- Cleans and normalizes data  
- Joins weather data to bike-sharing data  
- Writes Parquet outputs to `data/processed`

### **3️⃣ Loading**
- Writes the processed data into PostgreSQL:
  - `dim_station` → Station metadata  
  - `dim_weather` → Weather conditions  
  - `fact_bike_weather` → Aggregated facts linking bike availability to weather  

---
## Conclusion

The ETL BikeWeather Pipeline exemplifies the design and deployment of a complete, production-grade data engineering solution.
By integrating Apache Airflow, PySpark, PostgreSQL, and Docker, it transforms complex, real-world data into structured, analytics-ready insights that directly support business decisions in the urban mobility sector. This project highlights expertise in:
Building scalable, automated pipelines using orchestration and containerization tools
Designing fault-tolerant ETL systems driven by configuration and modular design
Bridging technical engineering and business impact, enabling smarter operations through reliable data
Ultimately, the pipeline demonstrates how a well-architected data workflow can turn raw, scattered information into actionable intelligence — a critical capability in today’s data-driven organizations.