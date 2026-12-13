USE sql_data_exploration_project;

-- १. CovidDeaths डेटा लोड करा
LOAD DATA LOCAL INFILE 'E:/Desktop/CovidDeaths.csv'
INTO TABLE coviddeaths
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- २. CovidVaccinations डेटा लोड करा
LOAD DATA LOCAL INFILE 'E:/Desktop/CovidVaccinations.csv'
INTO TABLE covidvaccinations
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


USE sql_data_exploration_project;
SELECT * FROM coviddeaths;

USE sql_data_exploration_project;

-- 1. Data Inspection (Initial Data Selection)
SELECT location, date, total_cases, new_cases, total_deaths, population
FROM coviddeaths
WHERE continent != ''
ORDER BY 1, 2;

-- 2. Total Cases vs Total Deaths (Likelihood of death in the event of contracting COVID-19 in India)
SELECT location, date, total_cases, total_deaths, 
       (total_deaths / total_cases) * 100 AS DeathPercentage
FROM coviddeaths
WHERE location = 'India' AND continent != ''
ORDER BY 1, 2;

-- 3. Total Cases vs Population (What percentage of the population has been infected?)
SELECT location, date, population, total_cases, 
       (total_cases / population) * 100 AS PercentPopulationInfected
FROM coviddeaths
WHERE continent != ''
ORDER BY 1, 2;


-- 4. Countries with the highest infection rate (relative to population)
SELECT location, population, 
       MAX(CAST(total_cases AS UNSIGNED)) AS HighestInfectionCount,  
       MAX((total_cases / population)) * 100 AS PercentPopulationInfected
FROM coviddeaths
WHERE continent != ''
GROUP BY location, population
ORDER BY PercentPopulationInfected DESC;


-- 5. Countries with the highest number of deaths
SELECT location, 
       MAX(CAST(total_deaths AS UNSIGNED)) AS TotalDeathCount
FROM coviddeaths
WHERE continent != ''
GROUP BY location
ORDER BY TotalDeathCount DESC;


-- 6. Analysis by Continent (Continents with Highest Death Count)
SELECT continent, 
       MAX(CAST(total_deaths AS UNSIGNED)) AS TotalDeathCount
FROM coviddeaths
WHERE continent != ''
GROUP BY continent
ORDER BY TotalDeathCount DESC;

-- 7. Global Statistics (Global Numbers - total cases and deaths worldwide)
SELECT SUM(new_cases) AS total_cases, 
       SUM(CAST(new_deaths AS UNSIGNED)) AS total_deaths, 
       (SUM(CAST(new_deaths AS UNSIGNED)) / SUM(new_cases)) * 100 AS DeathPercentage
FROM coviddeaths
WHERE continent != '';

-- 8. Calculating the rolling count of vaccinations by joining both tables (JOIN + Window Function)
SELECT dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations,
       SUM(CAST(vac.new_vaccinations AS UNSIGNED)) OVER (PARTITION BY dea.location ORDER BY dea.location, dea.date) AS RollingPeopleVaccinated
FROM coviddeaths dea
JOIN covidvaccinations vac
    ON dea.location = vac.location AND dea.date = vac.date
WHERE dea.continent != ''
ORDER BY 2, 3;

-- 9. Calculating the vaccination percentage using CTE
WITH PopvsVac (Continent, Location, Date, Population, New_Vaccinations, RollingPeopleVaccinated) AS (
    SELECT dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations,
           SUM(CAST(vac.new_vaccinations AS UNSIGNED)) OVER (PARTITION BY dea.location ORDER BY dea.location, dea.date) AS RollingPeopleVaccinated
    FROM coviddeaths dea
    JOIN covidvaccinations vac
        ON dea.location = vac.location AND dea.date = vac.date
    WHERE dea.continent != ''
)
SELECT *, (RollingPeopleVaccinated / Population) * 100 AS PercentPopulationVaccinated
FROM PopvsVac;

-- 10. Storing data by creating a temporary table (Using Temporary Table)
DROP TEMPORARY TABLE IF EXISTS PercentPopulationVaccinated;
CREATE TEMPORARY TABLE PercentPopulationVaccinated (
    Continent VARCHAR(255),
    Location VARCHAR(255),
    Date VARCHAR(50),
    Population DOUBLE,
    New_vaccinations VARCHAR(50),
    RollingPeopleVaccinated DOUBLE
);

INSERT INTO PercentPopulationVaccinated
SELECT dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations,
       SUM(CAST(vac.new_vaccinations AS UNSIGNED)) OVER (PARTITION BY dea.location ORDER BY dea.location, dea.date) AS RollingPeopleVaccinated
FROM coviddeaths dea
JOIN covidvaccinations vac
    ON dea.location = vac.location AND dea.date = vac.date
WHERE dea.continent != '';

SELECT *, (RollingPeopleVaccinated / Population) * 100 AS PercentVaccinated
FROM PercentPopulationVaccinated;

-- 11. Next: Creating a View for Tableau / Power BI dashboards
CREATE OR REPLACE VIEW PercentPopulationVaccinatedView AS
SELECT dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations,
       SUM(CAST(vac.new_vaccinations AS UNSIGNED)) OVER (PARTITION BY dea.location ORDER BY dea.location, dea.date) AS RollingPeopleVaccinated
FROM coviddeaths dea
JOIN covidvaccinations vac
    ON dea.location = vac.location AND dea.date = vac.date
WHERE dea.continent != '';


