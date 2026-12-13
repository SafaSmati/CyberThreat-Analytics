# CyberThreat Analytics
### Cyberattack Analysis Using Hadoop, Hive and Power BI

## Project Overview

CyberThreat Analytics is a Big Data project focused on analyzing network traffic and identifying cyberattack patterns using Hadoop, Hive and Power BI.

The project uses the UNSW-NB15 dataset to explore network traffic, distinguish normal activity from malicious activity, and analyze different categories of cyberattacks through distributed data processing and visualization.

## Objectives

- Store and manage network traffic data using HDFS.
- Process large datasets using Apache Hive.
- Perform analytical queries using HiveQL.
- Analyze normal traffic and cyberattack categories.
- Visualize the results through an interactive Power BI dashboard.
- Understand how HiveQL queries are translated into MapReduce execution plans.

## Technologies Used

- **Apache Hadoop 3.3.6** – Distributed storage and processing.
- **Apache Hive 3.1.3** – SQL-based analysis of Big Data.
- **HDFS** – Distributed file storage.
- **HiveQL** – Data analysis and querying.
- **Power BI** – Data visualization and dashboard creation.
- **UNSW-NB15** – Network intrusion detection dataset.

## Dataset

The project uses the UNSW-NB15 dataset, a network traffic dataset designed for cybersecurity research.

Dataset source: https://research.unsw.edu.au/projects/unsw-nb15-dataset

The training dataset contains **175,341 records**, excluding the header.

## Project Structure

CyberThreat-Analytics/
│
├── Project-Report.pdf
│  
├── Exports/
│   ├── traffic.csv
│   ├── categories.csv
│   ├── protocoles.csv
│   ├── services.csv
│   └── etats.csv
│
├── Hive-Scripts/
│   ├── 01_create_database_table.hql
│   ├── 02_data_analysis.hql
│   ├── 03_export_results.hql
│   └── 04_mapreduce_explain.hql
│
├── PowerBI/
│   └── big data.pbix
│   └── dashboard.png
│
│
└── README.md

## Key Results

### Traffic Classification

| Traffic Type | Records | Percentage |
|---|---:|---:|
| Normal | 56,000 | 31.94% |
| Attack | 119,341 | 68.06% |
| **Total** | **175,341** | **100%** |

### Most Frequent Attack Categories

| Attack Category | Records |
|---|---:|
| Generic | 40,000 |
| Exploits | 33,393 |
| Fuzzers | 18,184 |
| DoS | 12,264 |
| Reconnaissance | 10,491 |

## Implementation Workflow

1. **Data Storage:** Upload the UNSW-NB15 dataset into HDFS.
2. **Data Preparation:** Create an external Hive table linked to the HDFS training dataset.
3. **Data Analysis:** Execute HiveQL queries to analyze traffic, protocols, services and attack categories.
4. **Execution Plan:** Use EXPLAIN to examine the query execution plan and demonstrate MapReduce processing.
5. **Visualization:** Export analytical results and build a Power BI dashboard.

## Project Documentation

The complete project report is available in PDF format in the `Documentation/` folder.

It includes:
- Hadoop environment configuration and setup.
- HDFS commands and dataset storage.
- Hive database and external table creation.
- HiveQL queries and analytical results.
- Data export and preparation for Power BI.
- MapReduce execution plan analysis using EXPLAIN.
- Screenshots documenting the implementation steps and results.

**The report provides a detailed overview of the practical implementation, supported by screenshots captured in the Ubuntu virtual machine.**

## Author
**Mariem Marhag**
**Safa Smati**  
Business Intelligence Student  
École Supérieure d'Économie Numérique (ESEN)  
Université de La Manouba

GitHub: https://github.com/SafaSmati
