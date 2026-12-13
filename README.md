<div align="center">

# 🦠 COVID-19 Global Data Exploration

### An End-to-End SQL Data Exploration Project using MySQL

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=500&size=18&pause=1000&color=36BCF7&center=true&vCenter=true&width=600&lines=Exploring+Global+COVID-19+Data;Analyzing+Cases+%26+Deaths;Tracking+Global+Vaccination+Progress;Turning+Raw+Data+into+Insights" alt="Typing SVG" />

<br>

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-025E8C?style=for-the-badge&logo=amazondocumentdb&logoColor=white)
![Data Analysis](https://img.shields.io/badge/Data_Analysis-FF6F00?style=for-the-badge&logo=databricks&logoColor=white)
![Status](https://img.shields.io/badge/Project-Completed-success?style=for-the-badge)

<br>

**Transforming 170,000+ COVID-19 records into meaningful analytical insights using SQL.**

</div>

---

## 📌 Project Overview

The **COVID-19 Global Data Exploration** project focuses on analyzing worldwide pandemic data using **MySQL**.

The project explores COVID-19 cases, deaths, infection rates, continental impacts, and vaccination progress to understand the global impact of the pandemic.

Using SQL queries, aggregations, joins, window functions, CTEs, and views, this project transforms raw datasets into meaningful insights.

### 🎯 Project Objectives

- Analyze global COVID-19 infection and death trends.
- Calculate country-wise infection and mortality percentages.
- Identify the most affected countries and continents.
- Understand global vaccination progress.
- Practice real-world SQL data exploration techniques.

---

## 📊 Dataset Overview

**Dataset Source:** [Our World in Data – COVID-19 Dataset](https://ourworldindata.org/covid-cases)

| Dataset | Description |
|---|---|
| CovidDeaths.csv | Daily COVID-19 cases, deaths, and population metrics |
| CovidVaccinations.csv | Daily vaccination and testing statistics |

### Dataset Statistics

| Metric | Details |
|---|---|
| Total Records | 170,000+ |
| Attributes | 37 |
| Data Format | CSV |
| Database | MySQL |
| Analysis Language | SQL |
| Data Source | Our World in Data |

---

## 🔄 Data Workflow & Architecture

The project follows a structured SQL data exploration and analysis workflow.

```mermaid
flowchart TD
    A["COVID Deaths CSV"] --> C[("MySQL Database")]
    B["COVID Vaccinations CSV"] --> C

    C --> D["Data Exploration"]

    D --> E["Country-wise Analysis"]
    D --> F["Continent-wise Analysis"]
    D --> G["Global Analysis"]

    C --> H["JOIN + Window Functions"]

    H --> I["CTE"]
    H --> J["Temporary Table"]
    H --> K["SQL View"]

    I --> L["Vaccination Insights"]
    J --> L
    K --> M["Power BI / Tableau"]

    classDef source fill:#073763,stroke:#1e6091,color:#bde0fe
    classDef database fill:#073763,stroke:#1e6091,color:#bde0fe
    classDef analysis fill:#073763,stroke:#1e6091,color:#bde0fe
    classDef advanced fill:#073763,stroke:#1e6091,color:#bde0fe

    class A,B source
    class C database
    class D,E,F,G analysis
    class H,I,J,K,L,M advanced

    linkStyle default stroke:#94a3b8,stroke-width:1px

### Workflow Steps

1. **Data Collection:** Obtained COVID-19 datasets from Our World in Data.
2. **Data Import:** Imported CSV datasets into MySQL.
3. **Data Exploration:** Examined records, columns, and data distributions.
4. **Data Transformation:** Applied filtering and type conversion.
5. **SQL Analysis:** Used aggregations, joins, CTEs, and window functions.
6. **Insights Generation:** Analyzed infection, mortality, and vaccination trends.

---

## 🛠️ Technical Skills & SQL Concepts

This project demonstrates practical implementation of the following SQL concepts.

| SQL Concept | Application |
|---|---|
| SELECT & WHERE | Retrieving and filtering records |
| ORDER BY | Sorting analytical results |
| Aggregate Functions | SUM(), MAX(), AVG(), COUNT() |
| GROUP BY | Country-wise and continent-wise analysis |
| CAST() | Converting text values into numeric data |
| JOIN | Combining COVID deaths and vaccination datasets |
| Window Functions | Calculating cumulative vaccinations |
| CTEs | Simplifying complex SQL queries |
| Temporary Tables | Storing intermediate analytical results |
| Views | Creating reusable analytical datasets |
| LOAD DATA INFILE | Bulk CSV data ingestion |

### 🔍 Important SQL Techniques

**1. Data Filtering & Type Conversion**
```sql
WHERE continent != '';

CAST(new_cases AS UNSIGNED)
```

**2. Aggregations**
```sql
SELECT
    location,
    MAX(total_cases) AS HighestCases,
    MAX(total_deaths) AS TotalDeaths
FROM coviddeaths
GROUP BY location;
```

**3. Table Joins**
```sql
SELECT *
FROM coviddeaths dea
JOIN covidvaccinations vac
    ON dea.location = vac.location
    AND dea.date = vac.date;
```

**4. Window Functions**
```sql
SUM(new_vaccinations) OVER (
    PARTITION BY location
    ORDER BY date
) AS RollingPeopleVaccinated
```

**5. Common Table Expressions (CTEs)**

Used CTEs to organize complex calculations and improve query readability.

**6. SQL Views**

Created reusable views to make analytical results accessible for future visualization.

---

## 📈 Key Analytical Questions

The project explores the following business and analytical questions:

| No. | Analytical Question | SQL Techniques |
|---|---|---|
| 01 | What is the likelihood of dying after contracting COVID-19? | Calculations, Aggregations |
| 02 | What percentage of a country's population was infected? | MAX(), GROUP BY |
| 03 | Which countries experienced the highest infection rates? | Aggregations, Sorting |
| 04 | Which continents recorded the highest death counts? | GROUP BY, MAX() |
| 05 | What were the global COVID-19 case and death totals? | SUM(), Calculations |
| 06 | How did vaccination progress over time? | JOIN, Window Functions |
| 07 | What percentage of the population received vaccinations? | CTEs, Calculations |

---

## 📊 Key Performance Indicators (KPIs)

The following indicators were explored through SQL analysis.

<div align="center">

| KPI | Description |
|---|---|
| 🌍 Total Cases | Cumulative reported COVID-19 cases |
| ⚰️ Total Deaths | Cumulative reported COVID-19 deaths |
| 📉 Death Percentage | Deaths relative to reported cases |
| 🦠 Infection Rate | Infected population percentage |
| 💉 Vaccination Progress | Cumulative vaccination count |
| 📊 Vaccination Percentage | Vaccinations relative to population |

</div>

---

## 💡 Key Insights

The SQL analysis focuses on identifying:

- **Mortality Trends:** Understanding differences in death percentages across countries.
- **Infection Patterns:** Comparing infection rates against country populations.
- **Geographical Impact:** Identifying heavily affected countries and continents.
- **Global Impact:** Examining overall pandemic statistics.
- **Vaccination Progress:** Tracking cumulative vaccination growth over time.

---

## 📂 Repository Structure

```text
COVID-19-Data-Exploration/
│
├── 📁 data/
│   ├── CovidDeaths.csv
│   └── CovidVaccinations.csv
│
├── 📁 sql/
│   └── COVID_Data_Exploration.sql
│
└── 📄 README.md
```

---

## 🚀 How to Run This Project

### Prerequisites

- MySQL Server
- MySQL Workbench
- Basic knowledge of SQL

### Step 1: Clone Repository

```bash
git clone https://github.com/YOUR-USERNAME/YOUR-REPOSITORY.git
```

### Step 2: Navigate to Project

```bash
cd COVID-19-Data-Exploration
```

### Step 3: Create Database

```sql
CREATE DATABASE sql_data_exploration_project;

USE sql_data_exploration_project;
```

### Step 4: Import Datasets

Import the following CSV files into MySQL tables:

- `coviddeaths`
- `covidvaccinations`

### Step 5: Execute SQL Queries

Open the following SQL file in MySQL Workbench:

```text
sql/COVID_Data_Exploration.sql
```

Execute the queries to explore the datasets and generate analytical results.

---

## 🔮 Future Improvements

- Build an interactive dashboard using Power BI.
- Connect SQL Views to Power BI.
- Visualize country-wise infection and mortality trends.
- Create vaccination progress dashboards.
- Add more advanced analytical queries.

---

## 📚 Data Source & References

- [Our World in Data – COVID-19](https://ourworldindata.org/covid-cases)
- [MySQL Documentation](https://dev.mysql.com/doc/)

---

<div align="center">

### ⭐ If you find this project interesting, consider giving it a star!

**Built with 💙 using MySQL & SQL**

*Exploring Data. Discovering Patterns. Generating Insights.*

</div>
