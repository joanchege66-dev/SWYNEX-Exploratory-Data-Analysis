/*
Project: Global Layoffs Exploratory Data Analysis
Internship: SWYNEX Technologies
Task 2: Exploratory Data Analysis (EDA)
Tool: Microsoft SQL Server

Objective:
To explore the cleaned global layoffs dataset,
calculate descriptive statistics, identify trends,
patterns and anomalies, and derive useful insights.
*/

USE GlobalLayoffs;

SELECT *
FROM dbo.LayoffsStaging;

SELECT COUNT (*) AS TotalRecords
FROM dbo.LayoffsStaging;

SELECT COUNT (DISTINCT company)
FROM dbo.LayoffsStaging;

SELECT COUNT (DISTINCT industry)
FROM dbo.LayoffsStaging;

SELECT COUNT (DISTINCT country)
FROM dbo.LayoffsStaging;

-- Determining the date range and years covered by the dataset
SELECT 
	MIN([date]) AS EarliestDate,
	MAX([date]) AS LatestDate,
	COUNT (DISTINCT YEAR([date])) AS TotalYears
FROM dbo.LayoffsStaging;

-- Calculating descriptive statistics for total employee layoffs
SELECT company, SUM (total_laid_off) TotalLayoffs2
FROM dbo.LayoffsStaging
GROUP BY company
ORDER BY TotalLayoffs2 DESC;
--From this data, Amazon, had the most Layoffs

SELECT industry, SUM (total_laid_off) TotalLayoffs2
FROM dbo.LayoffsStaging
GROUP BY industry
ORDER BY TotalLayoffs2 DESC;
--The consumer Insustry had the most Layoffs

SELECT country, SUM (total_laid_off) TotalLayoffs2
FROM dbo.LayoffsStaging
GROUP BY country
ORDER BY TotalLayoffs2 DESC;
--United States had the most Layoffs

SELECT Year([date]), SUM (total_laid_off) TotalLayoffs2
FROM dbo.LayoffsStaging
GROUP BY Year([date])
ORDER BY TotalLayoffs2 DESC;
--2022 had the most layoffs

SELECT COUNT (DISTINCT company) AS CompaniesWithFullLayoffs
FROM dbo.LayoffsStaging
WHERE percentage_laid_off = 1;
--115 companies laid off 100% of their employees

SELECT 
	SUM (total_laid_off) AS TotalLayoffs,
	MIN (total_laid_off) AS MinimumLayoffs,
	MAX (total_laid_off) AS MaximumLayoffs,
	CAST (AVG (CAST (total_laid_off AS DECIMAL (10,2))) AS DECIMAL (10,2)) AS AverageLayoffs,
	ROUND (STDEV(total_laid_off), 2) AS StandardDeviation
FROM dbo.LayoffsStaging;

--The standard deviation is considerably higher than the mean, 
--indicating substantial variability in the reported layoff figures.
--We need to investigate whether unusually large layoff events are 
--pulling the mean upwards. The median will help us understand the 
--typical layoff event without being heavily influenced by extreme values

-- Calculating the median number of employees laid off
SELECT DISTINCT
	PERCENTILE_CONT (0.5)
	WITHIN GROUP (ORDER BY total_laid_off)
	OVER () AS MedianLayoffs
FROM dbo.LayoffsStaging;

-- Calculating quartiles and interquartile range to identify the distribution of layoffs

SELECT DISTINCT
    PERCENTILE_CONT(0.25)
    WITHIN GROUP (ORDER BY total_laid_off)
    OVER() AS Q1,

    PERCENTILE_CONT(0.50)
    WITHIN GROUP (ORDER BY total_laid_off)
    OVER() AS Q2,

    PERCENTILE_CONT(0.75)
    WITHIN GROUP (ORDER BY total_laid_off)
    OVER() AS Q3
FROM dbo.LayoffsStaging;

WITH QuartileRecords AS 
(SELECT DISTINCT
    PERCENTILE_CONT(0.25)
    WITHIN GROUP (ORDER BY total_laid_off)
    OVER() AS Q1,

    PERCENTILE_CONT(0.50)
    WITHIN GROUP (ORDER BY total_laid_off)
    OVER() AS Q2,

    PERCENTILE_CONT(0.75)
    WITHIN GROUP (ORDER BY total_laid_off)
    OVER() AS Q3
FROM dbo.LayoffsStaging)
SELECT Q1, Q2, Q3, (Q3 - Q1) AS IQR
FROM QuartileRecords;

WITH QuartileRecords AS 
(SELECT DISTINCT
    PERCENTILE_CONT(0.25)
    WITHIN GROUP (ORDER BY total_laid_off)
    OVER() AS Q1,

    PERCENTILE_CONT(0.50)
    WITHIN GROUP (ORDER BY total_laid_off)
    OVER() AS Q2,

    PERCENTILE_CONT(0.75)
    WITHIN GROUP (ORDER BY total_laid_off)
    OVER() AS Q3
FROM dbo.LayoffsStaging)
SELECT
    Q1,
    Q2,
    Q3,
    (Q3 - Q1) AS IQR,
    Q1 - 1.5 * (Q3 - Q1)AS LowerBoundary,
    Q3 + 1.5 * (Q3 - Q1) AS UpperBoundary
FROM QuartileRecords;

-- Identifying unusually large layoff events using the IQR upper boundary
SELECT DISTINCT company, industry, country, total_laid_off, [date]
FROM dbo.LayoffsStaging
WHERE total_laid_off > 396
ORDER BY total_laid_off DESC;

-- Analyzing total employee layoffs by funding stage

SELECT stage,
SUM(total_laid_off) AS TotalLayoffs
FROM dbo.LayoffsStaging
WHERE stage IS NOT NULL
GROUP BY stage
ORDER BY TotalLayoffs DESC;

-- Analyzing monthly employee layoff trends over time
SELECT
    YEAR([date]) AS LayoffYear,
    MONTH([date]) AS LayoffMonth,
    SUM(total_laid_off) AS TotalLayoffs
FROM dbo.LayoffsStaging
WHERE [date] IS NOT NULL
GROUP BY YEAR([date]), MONTH([date])
ORDER BY LayoffYear ASC, LayoffMonth ASC;