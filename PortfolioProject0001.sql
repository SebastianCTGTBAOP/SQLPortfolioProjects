--Basic data cleaning

-- DELETE FROM PortfolioProject0001.dbo.AQI WHERE Country IS NULL;

SELECT *
FROM PortfolioProject0001.dbo.AQI;

-- Getting the names of all countries (there are 174)

/*SELECT DISTINCT Country
FROM PortfolioProject0001.dbo.AQI;*/

-- AQI by country (worst AQI_Value is 500, best is 7)

SELECT Country, AQI_Value
FROM PortfolioProject0001.dbo.AQI
ORDER BY AQI_Value DESC;

--Which countries have cities with the best and worst AQI
/*
Worst: India, Pakistan, Russian Federation, South Africa, United States of America (500)
Best: Ecuador, Papua New Guinea, Peru, Indonesia, Argentina (7 - 11)
*/

/*
SELECT DISTINCT TOP 10 Country, AQI_Value
FROM PortfolioProject0001.dbo.AQI
ORDER BY AQI_Value ASC;

SELECT DISTINCT TOP 10 Country, AQI_Value
FROM PortfolioProject0001.dbo.AQI
ORDER BY AQI_Value DESC;*/


--Identify unique values for Air Quality quantifiers

/*
SELECT DISTINCT AQI_Value
FROM PortfolioProject0001.dbo.AQI
ORDER BY AQI_Value ASC;

SELECT DISTINCT CO_AQI_Value
FROM PortfolioProject0001.dbo.AQI
ORDER BY CO_AQI_Value ASC;

SELECT DISTINCT Ozone_AQI_Value
FROM PortfolioProject0001.dbo.AQI
ORDER BY Ozone_AQI_Value ASC;

SELECT DISTINCT NO2_AQI_Value
FROM PortfolioProject0001.dbo.AQI
ORDER BY NO2_AQI_Value ASC;

SELECT DISTINCT PM2_5_AQI_Value
FROM PortfolioProject0001.dbo.AQI
ORDER BY PM2_5_AQI_Value ASC;*/

--Identify unique values for Air Quality qualifiers

/*
--6
SELECT DISTINCT AQI_Category
FROM PortfolioProject0001.dbo.AQI;

--3
SELECT DISTINCT CO_AQI_Category
FROM PortfolioProject0001.dbo.AQI;

--5
SELECT DISTINCT Ozone_AQI_Category
FROM PortfolioProject0001.dbo.AQI;

--2
SELECT DISTINCT NO2_AQI_Category
FROM PortfolioProject0001.dbo.AQI;

--6
SELECT DISTINCT PM2_5_AQI_Category
FROM PortfolioProject0001.dbo.AQI;*/

--Checking AQI in the cities of large countries (global average - 63)

--United States (Average AQI - 59)

/*
SELECT Country, City, AQI_Value, (
SELECT AVG(AQI_Value) FROM PortfolioProject0001.dbo.AQI
WHERE Country LIKE 'United States of America') AS [Average AQI]
FROM PortfolioProject0001.dbo.AQI
WHERE Country LIKE 'United States of America'
ORDER BY AQI_Value;*/

--China (Average AQI - 124)

/*
SELECT Country, City, AQI_Value, (
SELECT AVG(AQI_Value) FROM PortfolioProject0001.dbo.AQI
WHERE Country LIKE 'China') AS [Average AQI]
FROM PortfolioProject0001.dbo.AQI
WHERE Country LIKE 'China'
ORDER BY AQI_Value;*/

--Russian Federation (Average AQI - 42)

/*
SELECT Country, City, AQI_Value, (
SELECT AVG(AQI_Value) FROM PortfolioProject0001.dbo.AQI
WHERE Country LIKE 'Russian Federation') AS [Average AQI]
FROM PortfolioProject0001.dbo.AQI
WHERE Country LIKE 'Russian Federation'
ORDER BY AQI_Value;*/

--Brazil (Average AQI - 43)

/*
SELECT Country, City, AQI_Value, (
SELECT AVG(AQI_Value) FROM PortfolioProject0001.dbo.AQI
WHERE Country LIKE 'Brazil') AS [Average AQI]
FROM PortfolioProject0001.dbo.AQI
WHERE Country LIKE 'Brazil'
ORDER BY AQI_Value;*/

/*
--India (Average AQI - 142)

SELECT Country, City, AQI_Value, (
SELECT AVG(AQI_Value) FROM PortfolioProject0001.dbo.AQI
WHERE Country LIKE 'India') AS [Average AQI]
FROM PortfolioProject0001.dbo.AQI
WHERE Country LIKE 'India'
ORDER BY AQI_Value;*/

--Counting the number of Good, Moderate and Unhealthy cases providing them as percentages of the number of total cases (AQI_Category)

/*
SELECT COUNT(Country) AS [Total Cases], COUNT(CASE WHEN AQI_Category = 'Good' THEN Country END) AS [Cities with Good AQI], (COUNT(CASE WHEN AQI_Category = 'Good' THEN Country END) * 1.0/COUNT(Country))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --46%

SELECT COUNT(Country) AS [Total Cases], COUNT(CASE WHEN AQI_Category = 'Moderate' THEN Country END) AS [Cities with Moderate AQI], (COUNT(CASE WHEN AQI_Category = 'Moderate' THEN Country END) * 1.0/COUNT(Country))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --43%

SELECT COUNT(Country) AS [Total Cases], COUNT(CASE WHEN AQI_Category = 'Unhealthy' THEN Country END) AS [Cities with Unheathy AQI], (COUNT(CASE WHEN AQI_Category = 'Unhealthy' THEN Country END) * 1.0/COUNT(Country))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --5%
*/

--Counting the number of Good, Moderate and Unhealthy cases providing them as percentages of the number of total cases (CO_AQI_Category)

/*
SELECT COUNT(Country) AS [Total Cases], COUNT(CASE WHEN CO_AQI_Category = 'Good' THEN Country END) AS [Cities with Good CO AQI], (COUNT(CASE WHEN CO_AQI_Category = 'Good' THEN Country END) * 1.0/COUNT(Country))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; -- ~100%

SELECT COUNT(Country) AS [Total Cases], COUNT(CASE WHEN CO_AQI_Category = 'Moderate' THEN Country END) AS [Cities with Moderate CO AQI], (COUNT(CASE WHEN CO_AQI_Category = 'Moderate' THEN Country END) * 1.0/COUNT(Country))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; -- ~0%

SELECT COUNT(Country) AS [Total Cases], COUNT(CASE WHEN CO_AQI_Category = 'Unhealthy' THEN Country END) AS [Cities with Unheathy CO AQI], (COUNT(CASE WHEN CO_AQI_Category = 'Unhealthy' THEN Country END) * 1.0/COUNT(Country))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --0%
*/

--Counting the number of Good, Moderate and Unhealthy cases providing them as percentages of the number of total cases (Ozone_AQI_Category)

/*
SELECT COUNT(Country) AS [Total Cases], COUNT(CASE WHEN Ozone_AQI_Category = 'Good' THEN Country END) AS [Cities with Good Ozone AQI], (COUNT(CASE WHEN Ozone_AQI_Category = 'Good' THEN Country END) * 1.0/COUNT(Country))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --93%

SELECT COUNT(Country) AS [Total Cases], COUNT(CASE WHEN Ozone_AQI_Category = 'Moderate' THEN Country END) AS [Cities with Moderate Ozone AQI], (COUNT(CASE WHEN Ozone_AQI_Category = 'Moderate' THEN Country END) * 1.0/COUNT(Country))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --5%

SELECT COUNT(Country) AS [Total Cases], COUNT(CASE WHEN Ozone_AQI_Category = 'Unhealthy' THEN Country END) AS [Cities with Unheathy Ozone AQI], (COUNT(CASE WHEN Ozone_AQI_Category = 'Unhealthy' THEN Country END) * 1.0/COUNT(Country))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --1%
*/

--Counting the number of Good, Moderate and Unhealthy cases providing them as percentages of the number of total cases (NO2_AQI_Category)

/*
SELECT COUNT(Country) AS [Total Cases], COUNT(CASE WHEN NO2_AQI_Category = 'Good' THEN Country END) AS [Cities with Good NO2 AQI], (COUNT(CASE WHEN NO2_AQI_Category = 'Good' THEN Country END) * 1.0/COUNT(Country))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; -- ~100%

SELECT COUNT(Country) AS [Total Cases], COUNT(CASE WHEN NO2_AQI_Category = 'Moderate' THEN Country END) AS [Cities with Moderate NO2 AQI], (COUNT(CASE WHEN NO2_AQI_Category = 'Moderate' THEN Country END) * 1.0/COUNT(Country))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; -- ~0%

SELECT COUNT(Country) AS [Total Cases], COUNT(CASE WHEN NO2_AQI_Category = 'Unhealthy' THEN Country END) AS [Cities with Unheathy NO2 AQI], (COUNT(CASE WHEN NO2_AQI_Category = 'Unhealthy' THEN Country END) * 1.0/COUNT(Country))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --0%
*/

--Counting the number of Good, Moderate and Unhealthy cases providing them as percentages of the number of total cases (PM2_5)

/*
SELECT COUNT(Country) AS [Total Cases], COUNT(CASE WHEN PM2_5_AQI_Category = 'Good' THEN Country END) AS [Cities with Good PM2_5 AQI], (COUNT(CASE WHEN PM2_5_AQI_Category = 'Good' THEN Country END) * 1.0/COUNT(Country))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --47%

SELECT COUNT(Country) AS [Total Cases], COUNT(CASE WHEN PM2_5_AQI_Category = 'Moderate' THEN Country END) AS [Cities with Moderate PM2_5 AQI], (COUNT(CASE WHEN PM2_5_AQI_Category = 'Moderate' THEN Country END) * 1.0/COUNT(Country))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --42%

SELECT COUNT(Country) AS [Total Cases], COUNT(CASE WHEN PM2_5_AQI_Category = 'Unhealthy' THEN Country END) AS [Cities with Unheathy PM2_5 AQI], (COUNT(CASE WHEN PM2_5_AQI_Category = 'Unhealthy' THEN Country END) * 1.0/COUNT(Country))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --5%
*/

--Counting the number of Good, Moderate and Unhealthy cases (i.e. cities) by hemisphere (north/south) (AQI_Category)

--Northern
/*
SELECT COUNT(CASE WHEN lat >= 0 THEN Country END) AS [Total Cases], 
COUNT(CASE WHEN AQI_Category = 'Good' AND lat >= 0 THEN Country END) AS [Cities with Good AQI], 
(COUNT(CASE WHEN AQI_Category = 'Good' AND lat >= 0 THEN Country END) * 1.0/COUNT(CASE WHEN lat >= 0 THEN Country END))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --43%

SELECT COUNT(CASE WHEN lat >= 0 THEN Country END) AS [Total Cases], 
COUNT(CASE WHEN AQI_Category = 'Moderate' AND lat >= 0  THEN Country END) AS [Cities with Moderate AQI], 
(COUNT(CASE WHEN AQI_Category = 'Moderate' AND lat >= 0 THEN Country END) * 1.0/COUNT(CASE WHEN lat >= 0 THEN Country END))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --45%

SELECT COUNT(CASE WHEN lat >= 0 THEN Country END) AS [Total Cases], 
COUNT(CASE WHEN AQI_Category = 'Unhealthy' AND lat >= 0 THEN Country END) AS [Cities with Unhealthy AQI], 
(COUNT(CASE WHEN AQI_Category = 'Unhealthy' AND lat >= 0 THEN Country END) * 1.0/COUNT(CASE WHEN lat >= 0 THEN Country END))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --5%*/

--Southern
/*
SELECT COUNT(CASE WHEN lat < 0 THEN Country END) AS [Total Cases], 
COUNT(CASE WHEN AQI_Category = 'Good' AND lat < 0 THEN Country END) AS [Cities with Good AQI], 
(COUNT(CASE WHEN AQI_Category = 'Good' AND lat < 0 THEN Country END) * 1.0/COUNT(CASE WHEN lat < 0 THEN Country END))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --64%

SELECT COUNT(CASE WHEN lat < 0 THEN Country END) AS [Total Cases], 
COUNT(CASE WHEN AQI_Category = 'Moderate' AND lat < 0 THEN Country END) AS [Cities with Moderate AQI], 
(COUNT(CASE WHEN AQI_Category = 'Moderate' AND lat < 0 THEN Country END) * 1.0/COUNT(CASE WHEN lat < 0 THEN Country END))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --26%

SELECT COUNT(CASE WHEN lat < 0 THEN Country END) AS [Total Cases], 
COUNT(CASE WHEN AQI_Category = 'Unhealthy' AND lat < 0 THEN Country END) AS [Cities with Unhealthy AQI], 
(COUNT(CASE WHEN AQI_Category = 'Unhealthy' AND lat < 0 THEN Country END) * 1.0/COUNT(CASE WHEN lat < 0 THEN Country END))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --5%*/

--Counting the number of Good, Moderate and Unhealthy cases (i.e. cities) by hemisphere (west/east) (AQI_Category)

--Western
/*
SELECT COUNT(CASE WHEN lng < 0 THEN Country END) AS [Total Cases], 
COUNT(CASE WHEN AQI_Category = 'Good' AND lng < 0 THEN Country END) AS [Cities with Good AQI], 
(COUNT(CASE WHEN AQI_Category = 'Good' AND lng < 0 THEN Country END) * 1.0/COUNT(CASE WHEN lng < 0 THEN Country END))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --46%

SELECT COUNT(CASE WHEN lng < 0 THEN Country END) AS [Total Cases], 
COUNT(CASE WHEN AQI_Category = 'Moderate' AND lng < 0  THEN Country END) AS [Cities with Moderate AQI], 
(COUNT(CASE WHEN AQI_Category = 'Moderate' AND lng < 0 THEN Country END) * 1.0/COUNT(CASE WHEN lng < 0 THEN Country END))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --46%

SELECT COUNT(CASE WHEN lng < 0 THEN Country END) AS [Total Cases], 
COUNT(CASE WHEN AQI_Category = 'Unhealthy' AND lng < 0 THEN Country END) AS [Cities with Unhealthy AQI], 
(COUNT(CASE WHEN AQI_Category = 'Unhealthy' AND lng < 0 THEN Country END) * 1.0/COUNT(CASE WHEN lng < 0 THEN Country END))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --2%
*/

--Eastern
/*
SELECT COUNT(CASE WHEN lng >= 0 THEN Country END) AS [Total Cases], 
COUNT(CASE WHEN AQI_Category = 'Good' AND lng >= 0 THEN Country END) AS [Cities with Good AQI], 
(COUNT(CASE WHEN AQI_Category = 'Good' AND lng >= 0 THEN Country END) * 1.0/COUNT(CASE WHEN lng >= 0 THEN Country END))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --45%

SELECT COUNT(CASE WHEN lat >= 0 THEN Country END) AS [Total Cases], 
COUNT(CASE WHEN AQI_Category = 'Moderate' AND lng >= 0 THEN Country END) AS [Cities with Moderate AQI], 
(COUNT(CASE WHEN AQI_Category = 'Moderate' AND lng >= 0 THEN Country END) * 1.0/COUNT(CASE WHEN lng >= 0 THEN Country END))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --40%

SELECT COUNT(CASE WHEN lng >= 0 THEN Country END) AS [Total Cases], 
COUNT(CASE WHEN AQI_Category = 'Unhealthy' AND lng >= 0 THEN Country END) AS [Cities with Unhealthy AQI], 
(COUNT(CASE WHEN AQI_Category = 'Unhealthy' AND lng >= 0 THEN Country END) * 1.0/COUNT(CASE WHEN lng >= 0 THEN Country END))*100 AS [Percentage of Total]
FROM PortfolioProject0001.dbo.AQI; --8%
*/