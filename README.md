# Global Layoffs – Exploratory Data Analysis (EDA)

**SWYNEX Technologies | Data Analytics Internship | Task 2**

## 1. Project Overview

This project focuses on the exploratory data analysis of global company layoffs using Microsoft SQL Server and Microsoft Excel.

It builds upon Task 1 of my SWYNEX Technologies Data Analytics Internship, where I cleaned, standardized and validated the Global Layoffs dataset to improve its quality, consistency and reliability.

In Task 2, I used the cleaned dataset to identify trends, patterns, anomalies and meaningful insights into workforce reductions across companies, industries, countries, funding stages and time periods.

## 2. Problem Statement

Workforce layoffs affect employees, organizations, industries and economies. However, raw data alone does not provide a clear understanding of the scale, distribution and patterns of these workforce reductions.

This project seeks to transform the cleaned global layoffs dataset into meaningful information through statistical analysis, comparative analysis and data visualization.

## 3. Project Objectives

- Explore and understand the structure and distribution of the cleaned dataset.
- Calculate descriptive statistics to summarize workforce layoffs.
- Identify companies, industries and countries with the highest reported layoffs.
- Examine annual and monthly layoff trends.
- Analyze workforce reductions across different funding stages.
- Identify unusually large layoff events using statistical methods.
- Examine records involving complete workforce layoffs.
- Communicate findings through visualizations and meaningful analytical insights.

## 4. Dataset Description

The analysis was conducted using the cleaned Global Layoffs dataset prepared during Task 1.

| Dataset Attribute | Description |
|---|---|
| Original data source | [Layoffs.fyi](https://layoffs.fyi/) |
| Total records | 1,995 |
| Unique companies | 1,628 |
| Number of variables | 9 |
| Earliest recorded date | March 11, 2020 |
| Latest recorded date | March 6, 2023 |
| Total reported layoffs | 383,659 |

The dataset includes one record with an unknown date.

### Dataset Variables

| Variable | Description |
|---|---|
| company | Name of the company reporting layoffs |
| location | Location associated with the layoff event |
| industry | Industry in which the company operates |
| total_laid_off | Number of employees laid off |
| percentage_laid_off | Proportion of the workforce laid off |
| date | Date of the reported layoff event |
| stage | Funding or development stage of the company |
| country | Country associated with the layoff event |
| funds_raised_millions | Reported funding raised in millions |

## 5. Tools and Technologies Used

### Microsoft SQL Server (SSMS)

I used Microsoft SQL Server to perform exploratory data analysis, calculate descriptive statistics, aggregate data, compare categories, identify trends and detect statistical outliers.

### Microsoft Excel

I used Microsoft Excel to create PivotTables, PivotCharts and a dashboard to summarize, visualize and communicate the analytical findings.

### GitHub

I used GitHub for project documentation, version control and sharing the dataset, SQL scripts, Excel workbook and analytical results.

## 6. Exploratory Data Analysis Methodology

### 6.1 Initial Data Exploration

- Examined the structure of the cleaned dataset.
- Determined the total number of records and unique companies.
- Reviewed the availability of layoff information.
- Identified missing values relevant to the analysis.

### 6.2 Descriptive Statistical Analysis

Calculated the following statistical measures:

- Total reported layoffs
- Minimum and maximum layoffs
- Mean
- Median
- Standard deviation
- First quartile
- Third quartile
- Interquartile range

### 6.3 Comparative Analysis

Analyzed total layoffs across companies, industries, countries and funding stages to determine which categories recorded the highest workforce reductions.

### 6.4 Time-Based Analysis

Examined annual and monthly layoff trends using SQL to identify changes in reported workforce reductions over time.

### 6.5 Outlier Detection

Applied the Interquartile Range (IQR) method to identify unusually large layoff events.

### 6.6 Data Visualization

Created Excel PivotTables and charts to summarize the findings and present the relationships between different variables.

## 7. Descriptive Statistics

| Statistical Measure | Result |
|---|---:|
| Total dataset records | 1,995 |
| Unique companies | 1,628 |
| Records with known layoff counts | 1,617 |
| Total reported layoffs | 383,659 |
| Minimum layoffs | 3 |
| Maximum layoffs in a single record | 12,000 |
| Mean layoffs | 237.27 |
| Median layoffs | 80 |
| Standard deviation | 769.81 |
| First quartile (Q1) | 36 |
| Third quartile (Q3) | 180 |
| Interquartile range (IQR) | 144 |

The mean is considerably higher than the median, indicating a positively skewed distribution in which relatively large layoff events influence the overall average.

## 8. Outlier Analysis

The Interquartile Range method was used to identify unusually large layoff events.

| Measure | Result |
|---|---:|
| First quartile (Q1) | 36 |
| Third quartile (Q3) | 180 |
| Interquartile range | 144 |
| Lower outlier boundary | -180 |
| Upper outlier boundary | 396 |
| Number of outlier records | 173 |

The outlier boundaries were calculated as follows:

- IQR = Q3 − Q1
- Lower boundary = Q1 − (1.5 × IQR)
- Upper boundary = Q3 + (1.5 × IQR)

A total of 173 records exceeded the upper boundary of 396 employees.

These observations were retained because unusually large layoff events provide valuable analytical information and are not necessarily data errors.

## 9. Annual Layoff Trends

| Year | Total Reported Layoffs |
|---|---:|
| 2020 | 80,998 |
| 2021 | 15,823 |
| 2022 | 160,661 |
| 2023 | 125,677 |
| Unknown date | 500 |
| **Grand Total** | **383,659** |

One record associated with Blackbaud contains 500 reported layoffs but has no recorded date. These layoffs are included in the overall total but excluded from the annual trend analysis.

The 2023 figures cover only the period up to March 6, 2023, and should not be interpreted as full-year totals.

## 10. Excel Dashboard and Data Visualization

I developed an Excel dashboard containing four visualizations:

- Top 10 Companies by Total Layoffs — Horizontal Bar Chart
- Top 10 Industries by Total Layoffs — Clustered Column Chart
- Layoff Trends Across the Top 5 Industries — Stacked Column Chart
- Layoffs by Funding Stage — Horizontal Bar Chart

These visualizations provide a comparative overview of workforce reductions across companies, industries, funding stages and time periods.

### Dashboard Preview

![Global Layoffs Exploratory Data Analysis Dashboard](Excel_EDA_Dashboard.png.png)

### PivotTable Analysis

![Excel PivotTable Analysis](Excel_Pivot_Tables.png.png)

## 11. Key Findings and Insights

### Insight 1: Concentration of Layoffs Among Major Companies

Amazon recorded the highest cumulative reported layoffs, with 18,150 employees affected, followed by Google with 12,000 and Meta with 11,000.

The ten companies with the highest reported layoffs accounted for 98,576 employees, representing approximately 25.69% of total reported layoffs.

This indicates a substantial concentration of workforce reductions among a relatively small group of companies.

### Insight 2: Consumer and Retail Industries Recorded the Highest Layoffs

The Consumer industry recorded the highest total layoffs at 45,182, followed by Retail at 43,613 and Other at 36,289.

Together, the Consumer and Retail industries accounted for 88,795 layoffs, representing approximately 23.14% of total reported layoffs.

These findings highlight the concentration of reported workforce reductions within particular industries.

### Insight 3: Geographical Concentration of Workforce Layoffs

The United States recorded 256,559 layoffs, representing approximately 66.87% of total reported layoffs.

India ranked second with 35,993 layoffs, followed by the Netherlands with 17,220.

This indicates that reported workforce reductions were heavily concentrated in the United States within the dataset. However, differences in workforce size and reporting coverage should be considered when interpreting geographical comparisons.

### Insight 4: Significant Increase in Layoffs During 2022

Reported layoffs increased from 15,823 in 2021 to 160,661 in 2022.

The 2022 total was more than ten times the number recorded in 2021, indicating a substantial increase in reported workforce reductions.

Although 125,677 layoffs were already recorded by March 6, 2023, the available 2023 data represents only part of the year and cannot be directly compared with complete annual totals.

### Insight 5: Post-IPO Companies Recorded the Highest Total Layoffs

Companies classified under the Post-IPO funding stage recorded 204,132 layoffs, representing approximately 53.21% of total reported layoffs.

This demonstrates that significant workforce reductions were not limited to startups and early-stage companies. Established publicly listed companies also accounted for a substantial proportion of reported layoffs.

However, higher absolute totals do not necessarily indicate higher workforce layoff rates.

### Insight 6: Layoff Events Followed a Positively Skewed Distribution

The average reported layoff size was 237.27 employees, while the median was 80 employees.

Additionally, 173 records exceeded the upper statistical outlier boundary of 396 employees.

These findings indicate that relatively large layoff events influenced the overall average. The median may therefore provide a more representative measure of a typical recorded layoff event.

### Insight 7: Complete Workforce Layoffs

The analysis identified 116 records in which companies reported laying off 100% of their workforce.

This highlights the severity of some workforce reduction events.

However, these records do not necessarily represent 116 unique companies, and complete workforce layoffs do not independently confirm permanent business closure.

### Insight 8: Changing Layoff Patterns Across Industries

The industry category classified as Other recorded 6,296 layoffs in 2022 and 28,512 layoffs in the available portion of 2023.

This indicates that workforce reduction patterns varied substantially across industries and reporting periods.

Further examination of individual companies classified under Other would provide additional context for understanding this increase.

## 12. Missing Values and Data Limitations

Although the dataset was cleaned during Task 1, some missing values were retained because the original information was unavailable.

| Variable | Missing Records | Percentage |
|---|---:|---:|
| percentage_laid_off | 423 | 21.20% |
| total_laid_off | 378 | 18.95% |
| stage | 320 | 16.04% |
| funds_raised_millions | 165 | 8.27% |
| date | 1 | 0.05% |
| industry | 1 | 0.05% |

Missing values were not treated as zeros because this would introduce misleading information into the analysis.

### Additional Limitations

- The total reported layoffs may underestimate actual workforce reductions because some records lack employee layoff counts.
- Companies may appear multiple times because of separate layoff events.
- The dataset does not necessarily capture every layoff event globally.
- The available 2023 data covers only part of the year.
- The earliest year, 2020, also has incomplete calendar-year coverage.
- The dataset does not establish the underlying causes of individual layoff decisions.
- Differences in reporting coverage may influence comparisons across countries and industries.
- Absolute layoff totals do not necessarily reflect layoff rates relative to workforce size.
- Average layoffs and total layoffs represent different statistical measures and should be interpreted separately.

## 13. Recommendations and Analytical Implications

Based on the findings:

- Organizations can monitor workforce reduction trends to support workforce planning and risk assessment.
- Industry-level analysis can help identify sectors experiencing significant employment disruptions.
- Geographical analysis can support targeted labour market research and employment policy discussions.
- Median and quartile statistics should be considered alongside averages when analyzing highly skewed data.
- Large layoff events should be investigated rather than automatically removed as statistical outliers.
- Future analysis could incorporate workforce size, company financial performance and economic indicators to provide additional context.

## 14. Repository Contents

| File | Description |
|---|---|
| Global_Layoffs_Cleaned.csv | Cleaned dataset used for exploratory analysis |
| SQL EDA script (.sql) | SQL queries used for exploratory and statistical analysis |
| Global_Layoffs_EDA.xlsx | Excel workbook containing data, PivotTables, charts and dashboard |
| SQL analysis screenshots | Supporting evidence of SQL queries and analytical results |
|Excel_Pivot_Tables.png.png | Excel PivotTable summaries |
| Excel_EDA_Dashboard.png.png | Final Excel dashboard |
| README.md | Project documentation and analytical insights |

## 15. Reproducing the Analysis

To reproduce the analysis:

1. Download the cleaned Global Layoffs CSV dataset.
2. Create a database named GlobalLayoffs in Microsoft SQL Server.
3. Import the cleaned dataset into a table named dbo.LayoffsStaging.
4. Ensure the numerical and date columns have appropriate data types and missing values are represented as SQL NULL.
5. Open and execute the SQL exploratory data analysis script.
6. Download and open the Global_Layoffs_EDA.xlsx workbook.
7. Explore the PivotTables and dashboard to review the visualized findings.

## 16. Skills Demonstrated

- Exploratory Data Analysis (EDA)
- Microsoft SQL Server
- SQL querying, filtering and data aggregation
- Descriptive statistical analysis
- Quartile and interquartile range analysis
- Statistical outlier detection
- Trend and pattern identification
- Microsoft Excel PivotTables and PivotCharts
- Dashboard development
- Data interpretation
- Analytical storytelling
- Technical documentation
- GitHub version control

## 17. Conclusion

This project strengthened my practical understanding of exploratory data analysis using Microsoft SQL Server and Microsoft Excel.

Through descriptive statistics, comparative analysis, outlier detection and data visualization, I transformed a cleaned dataset into meaningful insights about global workforce layoffs.

The project also demonstrated the importance of examining data from multiple perspectives, recognizing data limitations and communicating analytical findings clearly and accurately.

## Acknowledgements

This project was completed as Task 2 of the SWYNEX Technologies Data Analytics Internship.

Original dataset attribution: [Layoffs.fyi](https://layoffs.fyi/).

---

**Project:** Global Layoffs Exploratory Data Analysis

**Organization:** SWYNEX Technologies

**Internship:** Data Analytics Internship

**Task:** Task 2 – Exploratory Data Analysis

**Tools:** Microsoft SQL Server | Microsoft Excel | GitHub
