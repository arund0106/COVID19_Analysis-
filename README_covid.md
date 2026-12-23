# 🦠 COVID-19 Data Exploration using SQL

An SQL data analysis project that explores global COVID-19 cases, deaths and vaccinations. It looks at infection and death rates, compares countries and continents, and tracks how vaccination rolled out over time.

---

## 📌 Overview

COVID-19 data is large, changes daily and covers hundreds of locations. This project uses SQL to turn two raw tables (deaths and vaccinations) into clear answers to questions like:

- How likely was a person to die after being infected in a given country?
- What share of a country's population was infected?
- Which countries and continents had the highest death counts?
- How quickly did countries vaccinate their populations?

**Workflow:** Load raw data → Explore → Calculate rates → Compare countries and continents → Join tables → Track vaccination progress → Create a reusable view

---

## 📂 Dataset

The project uses two tables in the `covidanalysis` schema.

| Table | Source file | Contents |
|---|---|---|
| `covid_deaths` | `CovidDeaths` | Cases, deaths and population for each location and date |
| `covid_vaccinations` | `CovidVaccinations` | Testing, vaccination and country-level indicators for each location and date |

| Item | Details |
|---|---|
| Vaccinations table size | 85,171 rows × 37 columns |
| Locations | 219 (including continents and world totals) |
| Period | January 2020 to April 2021 |
| Join keys | `location` and `date` |

**Key columns used:** `continent`, `location`, `date`, `population`, `total_cases`, `new_cases`, `total_deaths`, `new_deaths`, `new_vaccinations`

> **Data note:** the dataset contains rows for whole continents and "World" (where `continent` is empty). The queries filter these out with `WHERE continent IS NOT NULL` when comparing countries.

---

## 🛠️ Tools

| Tool | Purpose |
|---|---|
| **Databricks SQL** | Running queries |
| **SQL** | Analysis: aggregations, joins, CTEs, window functions, views |
| **Excel / CSV** | Source data files |
| **GitHub** | Version control and sharing |

---

## 🔄 Steps

1. **Explored the data:** looked at the raw tables and kept only country-level rows (`continent IS NOT NULL`)
2. **Death rate:** calculated `total_deaths / total_cases` over time to show the likelihood of dying if infected (focused on India)
3. **Infection rate:** calculated `total_cases / population` to show the share of the population infected (India over time)
4. **Highest infection rate:** ranked all locations by the highest percentage of population infected
5. **Death counts:** found the highest death count per country and per continent
6. **Global numbers:** calculated worldwide total cases, total deaths and overall death percentage
7. **Joined the tables:** combined deaths and vaccinations on `location` and `date`
8. **Rolling vaccinations:** used a window function (`SUM() OVER (PARTITION BY location ORDER BY date)`) to build a running total of vaccinations per country
9. **Vaccination percentage:** used **CTEs** to divide the rolling total by population, then found the maximum percentage vaccinated per country
10. **Created a view:** saved the rolling vaccination query as `RollingPeopleVaccinated` for reuse in dashboards

---

## 📈 Results

The queries in `covid_analysis.sql` answer these questions:

| Analysis | What it shows |
|---|---|
| Death percentage (India) | Chance of dying after catching COVID-19, day by day |
| Cases vs. population (India) | How much of the population was infected over time |
| Highest infection rate by location | Which countries had the largest share of their population infected |
| Highest death count by country | Which countries lost the most people |
| Highest death count by continent | How the death toll compares across continents |
| Global numbers | Worldwide total cases, deaths and overall death percentage |
| Rolling vaccinations | Cumulative vaccinations per country, day by day |
| % of population vaccinated | How far each country got in vaccinating its population |

> 💡 *Tip: add screenshots of your query results to an `images/` folder and display them here, for example:*
> `![Death percentage in India](images/death_percentage_india.png)`

---

## ▶️ How to Run

**1. Clone the repository**
```bash
git clone https://github.com/<your-username>/<your-repo-name>.git
cd <your-repo-name>
```

**2. Load the data into Databricks**
- Create a schema named `covidanalysis`
- Upload `CovidDeaths` and `CovidVaccinations` and create two tables: `covidanalysis.covid_deaths` and `covidanalysis.covid_vaccinations`

**3. Run the queries**
- Open `covid_analysis.sql` in a Databricks SQL editor
- Run the queries one at a time, in order

---

## 📁 Project Structure

```
├── CovidDeaths             # Deaths and cases data
├── CovidVaccinations       # Vaccination data
├── covid_analysis.sql      # All SQL queries
└── README.md
```

---

## 👤 Author

**Arun D**
🔗 [www.linkedin.com/in/arun-durai-d162005](https://www.linkedin.com/in/arun-durai-d162005)
