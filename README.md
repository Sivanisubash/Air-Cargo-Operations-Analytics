# Air Cargo Operations Analytics

## Project Overview

Air cargo operations generate thousands of shipment events across different operational stages. Delays, bottlenecks, and poor data quality can affect delivery performance, increase operational costs, and reduce customer satisfaction.

This project presents an end-to-end analytics solution developed using Python, SQL Server, and Power BI. The dashboard helps monitor cargo activity, identify delay patterns, evaluate on-time performance, and track shipment data quality.

## Dashboard Preview

### Project Overview

<img width="1412" height="786" alt="project_overview" src="https://github.com/user-attachments/assets/c01b4e23-52bc-45a2-854a-68e9cb1986f2" />


### Executive Dashboard

<img width="1402" height="791" alt="executive_dashboard" src="https://github.com/user-attachments/assets/ae76da9e-bb33-4fa4-b706-48b940c5c386" />


## Business Problem

Cargo operations teams need a clear and centralized way to monitor shipment performance. Without an interactive reporting solution, it can be difficult to identify operational delays, compare shipment stages, and determine which events require immediate attention.

The goal of this project was to transform raw cargo event data into clear and actionable business insights.

## Main Business Questions

- How many shipments and cargo events are being processed?
- What is the overall on-time performance?
- Which shipment stages experience the highest delays?
- Which cargo events contribute most to operational bottlenecks?
- What percentage of shipment records meet data-quality standards?
- Which operational areas require immediate attention?

## Tools and Technologies

- Python
- SQL Server
- Microsoft Power BI
- Power Query
- DAX
- Data Modeling

## Project Workflow

1. Cleaned and prepared the raw data using Python.
2. Loaded the processed data into SQL Server.
3. Created SQL tables and analytical views.
4. Connected SQL Server to Power BI.
5. Built a data model and relationships.
6. Created DAX measures for business KPIs.
7. Designed an interactive executive dashboard.
8. Added slicers, filters, and report tooltips.

## Key Performance Indicators

- Total Shipments
- Total Cargo Events
- On-Time Performance
- Median Delay
- Data Quality Score

## Dashboard Features

- Executive KPI overview
- Cargo event analysis by stage
- On-time versus delayed event analysis
- Average delay analysis
- Top delay-causing events
- Shipment data-quality monitoring
- Interactive slicers and report tooltips

## Key Insights

- The dashboard processed 3,942 unique shipments and 56,082 cargo events.
- Overall on-time performance was approximately 63.9%.
- Delays varied across operational stages and cargo event types.
- Certain events contributed more significantly to operational delays.
- The shipment-quality assessment showed that the available records passed the defined data-quality checks.

## Repository Contents

📊 **Power BI Dashboard**
- Air_Cargo_Operations_Analytics.pbix

🎥 **Dashboard Demo**
- Air_Cargo_Operations_Analytics_Demo.mp4

🐍 **Python**
- data_cleaning.py
- Data preprocessing and transformation scripts

🗄️ **SQL Scripts**
- Database creation
- Table creation
- SQL views for reporting and analytics

📁 **Dataset**
- Cargo operations dataset used for analysis
