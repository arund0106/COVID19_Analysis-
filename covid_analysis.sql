SELECT *
FROM covidanalysis.covid_deaths
WHERE continent IS NOT NULL;

SELECT location,date,total_cases,new_cases,total_deaths 
FROM covidanalysis.covid_deaths
ORDER BY 1,2;

SELECT location,date,total_cases,total_deaths,(total_deaths/total_cases)*100 as death_percentage
FROM covidanalysis.covid_deaths
WHERE location = 'India'
ORDER BY 1,2;

SELECT location,date,total_cases,population
FROM covidanalysis.covid_deaths
WHERE location = 'India'
ORDER BY 1,2;

SELECT location,date,population,total_cases,(total_cases/population)*100 as cases_percentage
FROM covidanalysis.covid_deaths
WHERE location = 'India'
ORDER BY 1,2;

SELECT location,population,MAX(total_cases),MAX((total_cases/population))*100 as cases_percentage
FROM covidanalysis.covid_deaths
GROUP BY location,population
ORDER BY cases_percentage DESC;

SELECT location , MAX(total_deaths) AS DeathCount
FROM covidanalysis.covid_deaths
WHERE continent IS NOT NULL
GROUP BY location
ORDER BY DeathCount DESC;

SELECT continent , MAX(total_deaths) AS DeathCount
FROM covidanalysis.covid_deaths
WHERE continent IS NOT NULL
GROUP BY continent
ORDER BY DeathCount DESC;

Select SUM(new_cases) as total_cases, SUM(cast(new_deaths as int)) as total_deaths, SUM(cast(new_deaths as int))/SUM(New_Cases)*100 as DeathPercentage
FROM covidanalysis.covid_deaths
where continent is not null 
order by 1,2;

SELECT *
FROM covidanalysis.covid_vaccinations;

SELECT d.continent , d.location , d.date , d.population , v.new_vaccinations
FROM covidanalysis.covid_deaths d
JOIN covidanalysis.covid_vaccinations v
ON d.location = v.location
AND d.date = v.date
where d.continent is not null 
order by 2,3;

SELECT d.continent , d.location , d.date , d.population , v.new_vaccinations , 
SUM(CAST(v.new_vaccinations as bigint)) OVER (PARTITION BY d.location ORDER BY d.location,d.date) AS x
FROM covidanalysis.covid_deaths d
JOIN covidanalysis.covid_vaccinations v
ON d.location = v.location
AND d.date = v.date
where d.continent is not null 
order by 2,3;

WITH PopvsVac AS 
(
SELECT d.continent , d.location , d.date , d.population , v.new_vaccinations , 
SUM(CAST(v.new_vaccinations as bigint)) OVER (PARTITION BY d.location ORDER BY d.location,d.date) AS RollingPeopleVaccinated
FROM covidanalysis.covid_deaths d
JOIN covidanalysis.covid_vaccinations v
ON d.location = v.location
AND d.date = v.date
where d.continent is not null
)
SELECT *, (RollingPeopleVaccinated/population)*100 AS Rolling_PercentofPeopleVaccinated
FROM PopvsVac 

WITH PopvsVac AS 
(
SELECT d.continent , d.location , d.date , d.population , v.new_vaccinations , 
SUM(CAST(v.new_vaccinations as bigint)) OVER (PARTITION BY d.location ORDER BY d.location,d.date) AS RollingPeopleVaccinated
FROM covidanalysis.covid_deaths d
JOIN covidanalysis.covid_vaccinations v
ON d.location = v.location
AND d.date = v.date
where d.continent is not null
), 
Maxpercent AS 
(
SELECT *, (RollingPeopleVaccinated/population)*100 AS Rolling_PercentofPeopleVaccinated
FROM PopvsVac
)
SELECT  location , MAX(Rolling_PercentofPeopleVaccinated) AS PercentofPeopleVaccinated
FROM Maxpercent
WHERE Rolling_PercentofPeopleVaccinated IS NOT NULL
GROUP BY location;

Create View RollingPeopleVaccinated as
SELECT d.continent , d.location , d.date , d.population , v.new_vaccinations , 
SUM(CAST(v.new_vaccinations as bigint)) OVER (PARTITION BY d.location ORDER BY d.location,d.date) AS RollingPeopleVaccinated
FROM covidanalysis.covid_deaths d
JOIN covidanalysis.covid_vaccinations v
ON d.location = v.location
AND d.date = v.date
where d.continent is not null;

SELECT * 
FROM RollingPeopleVaccinated;