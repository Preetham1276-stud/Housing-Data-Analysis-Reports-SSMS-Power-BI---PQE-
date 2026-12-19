
# Housing-Data-Analysis-SQL-Power-BI

### Dashboard Link: https://app.powerbi.com/view?r=eyJrIjoiMmFmZTUyMzMtMWZjOS00YThhLThiMGQtYTMwYjU1OTQ1OGM0IiwidCI6IjBmNjEyZWJkLTJhZWItNGI1MS1iMmU2LThiMzUxODQyZjI0MiJ9

## Project Overview

This project focuses on analyzing the housing market using SQL Server and Microsoft Power BI. The objective is to explore housing sales, property prices, regional trends, house types, and other economic factors that influence the real estate market.

SQL Server was used to explore the dataset, inspect its structure, perform basic data analysis, and implement data updates based on business requirements. Power BI was used to develop an interactive dashboard consisting of three report pages, providing insights into sales performance, housing market trends, and house type analysis.

The dashboard helps understand how housing prices vary across different regions, how different types of properties perform in the market, and how economic indicators such as inflation, interest rates, and mortgage bond yields relate to housing prices.

## Dataset Description

The dataset contains 100,000 housing transaction records with 19 columns.

The dataset includes the following information:

- Date and quarter of property transactions.
- House ID and house type.
- Sales type.
- Year of construction.
- Purchase price.
- Percentage change between offer price and purchase price.
- Number of rooms.
- Property size in square metres (SQM).
- Price per square metre.
- Property address, ZIP code, city, area, and region.
- Nominal interest rate.
- Annual inflation rate.
- Yield on mortgage credit bonds.

### Dataset Details

| Attribute | Details |
|---|---|
| Total Records | 100,000 |
| Total Columns | 19 |
| House Types | 5 |
| Sales Types | 4 |
| Regions | 4 |
| Database | SQL Server |
| Visualization Tool | Power BI |

## Tools & Technologies Used

- **SQL Server Management Studio (SSMS):** Database creation, querying, data exploration, and data manipulation.
- **Microsoft Power BI Desktop:** Data visualization and interactive dashboard development.
- **Power Query Editor:** Data preparation and transformation within Power BI.
- **DAX:** Calculated measures and analytical calculations.
- **CSV:** Source dataset format.

## Problem Statement

The housing market involves several factors that influence property prices and sales performance. Understanding these factors is essential for identifying market trends and making informed business decisions.

This project aims to analyze housing transactions to understand:

1. How housing sales are distributed across different geographical regions.
2. How average property prices and price per square metre vary across regions.
3. How different house types influence purchase prices and offer prices.
4. How sales performance changes over different years and quarters.
5. How offer prices compare with actual purchase prices.
6. How inflation rates, nominal interest rates, and mortgage bond yields vary across different house types.
7. How different sales categories contribute to overall housing market performance.

The interactive dashboard provides a consolidated view of these aspects, helping users explore housing market patterns through different visualizations and filters.

## Steps Followed

### Step 1: Database Creation

A database named `Project` was created in SQL Server.

```sql
CREATE DATABASE Project;
```

### Step 2: Data Exploration

The housing dataset was loaded into SQL Server as a table named `Housing Data`.

The following query was used to retrieve the records:

```sql
SELECT *
FROM [dbo].[Housing Data];
```

### Step 3: Inspecting Table Structure

The column names and their respective data types were inspected using the INFORMATION_SCHEMA view.

```sql
SELECT 
    column_name,
    data_type,
    character_maximum_length
FROM information_schema.columns
WHERE table_name = 'Housing Data';
```

This helped understand the structure of the dataset and identify the different data types used in the table.

### Step 4: Average Purchase Price Analysis

The average purchase price was calculated by grouping the records according to their sales type.

```sql
SELECT 
    sales_type,
    AVG(CAST(purchase_price AS DECIMAL(18, 2))) AS avg_purchase_price
FROM [dbo].[Housing Data]
GROUP BY sales_type;
```

This query helps compare average property purchase prices across different sales categories.

### Step 5: Updating Property Size Based on Business Requirements

As per the business requirement, the SQM value for houses having three rooms was updated to 100.

```sql
UPDATE [dbo].[Housing Data]
SET sqm = 100
WHERE no_rooms = 3;
```

### Step 6: Verifying Updated Records

The updated SQM values were checked using the following queries:

```sql
SELECT sqm
FROM [Housing Data]
WHERE no_rooms = 3;

SELECT DISTINCT sqm
FROM [Housing Data]
WHERE no_rooms = 3;
```

This ensured that the specified update was reflected in the database.

### Step 7: Connecting Data to Power BI

The housing dataset was used to develop the Power BI report.

Power BI was used to create visualizations that provide insights into sales performance, regional housing trends, and property characteristics.

### Step 8: Dashboard Development

A three-page interactive report was developed in Power BI Desktop.

The report was organized into the following sections:

**Page 1: Sales Performance**

The first page focuses on housing sales performance across different regions.

The following visualizations were included:

- Sales by Region.
- Sales details presented through a table.
- Average Price per SQM by Region.
- Key Influencers visual.
- Offer to SQM Ratio by Sales Type.

**Page 2: House Market Overview**

The second page focuses on overall housing market trends and price comparisons.

The following visualizations were included:

- Year-on-Year Sales Growth by Sales Type.
- Offer Price vs Purchase Price.
- Median Sales Price Change by Region.
- Units Sold.
- Last 12 Months Sales.

**Page 3: House Type Analysis**

The third page focuses on comparing different house types and their associated market and economic indicators.

The following visualizations were included:

- Average Purchase Price and Offer Price by House Type.
- Average Inflation, Yield, and Interest Rate by House Type.
- Average SQM and SQM Price by House Type.

The following slicers were also included to enable interactive filtering:

- Region.
- Area.
- City.
- ZIP Code.

## Key Measures & Calculations

The Power BI report includes analytical measures for evaluating housing market performance.

Some of the measures identified in the report include:

1. **Sales by Region:** Analyzes sales performance across geographical regions.
2. **Average Price per SQM:** Evaluates the average property price per square metre.
3. **Offer to SQM Ratio:** Analyzes the relationship between offer prices and property size.
4. **Year-on-Year Sales Growth:** Evaluates sales growth over different periods.
5. **Median Sales Price Change:** Analyzes median sales price changes across regions.
6. **Units Sold in Latest Year & Quarter:** Identifies the number of properties sold in the latest reporting period.
7. **Last 12 Months Sales:** Evaluates sales performance over the most recent 12-month period.

## Insights from the Dataset

Based on the original CSV dataset, the following observations can be made:

### 1. House Type Distribution

The dataset contains five different house types:

- Villa: 54,214 records.
- Apartment: 19,354 records.
- Summerhouse: 11,344 records.
- Townhouse: 10,184 records.
- Farm: 4,904 records.

Thus, Villas represent the largest category in the dataset.

### 2. Sales Type Distribution

The housing transactions are categorized into four sales types:

- Regular Sale: 88,232 records.
- Family Sale: 8,224 records.
- Other Sale: 2,489 records.
- Auction: 1,055 records.

Regular sales account for the majority of the transactions.

### 3. Regional Distribution

The dataset includes four geographical regions:

- Jutland: 49,937 records.
- Zealand: 39,740 records.
- Fyn & Islands: 9,264 records.
- Bornholm: 1,059 records.

Jutland has the highest number of housing transaction records.

### 4. Purchase Price Analysis

Based on the complete dataset:

- Average Purchase Price: Approximately 1,925,992.
- Median Purchase Price: 1,400,000.
- Average Property Size: Approximately 129.39 SQM.
- Average Price per SQM: Approximately 16,407.

These are overall dataset statistics and are not adjusted for individual dashboard filters.

### 5. Data Quality Observations

The dataset contains a small number of missing values:

- City: 11 missing values.
- Annual Inflation Rate: 77 missing values.
- Yield on Mortgage Credit Bonds: 77 missing values.

The remaining columns do not contain missing values in the supplied CSV file.

## Dashboard Pages

The Power BI report consists of three pages:

### 1. Sales Performance
   
   <img width="784" height="444" alt="image" src="https://github.com/user-attachments/assets/36d7716c-f08e-4a32-8fa9-f03cad39422e" />
   
### 2. House Market Overview
   
   <img width="783" height="446" alt="image" src="https://github.com/user-attachments/assets/5c6254d0-8dd9-4b3a-a5eb-e5c5ba9daa28" />
   
### 3. House Type Analysis
   
   <img width="791" height="444" alt="image" src="https://github.com/user-attachments/assets/9c1ea1e9-6c2b-456e-ab65-cf05b78d775e" />

Each page provides a different perspective on housing transactions and allows users to explore the data through interactive visualizations.

## Conclusion

This project demonstrates the use of SQL Server and Power BI for housing market analysis.

SQL Server was used for database creation, data exploration, aggregation, and data manipulation, while Power BI was used to transform the housing dataset into an interactive three-page analytical report.

The dashboard provides insights into regional sales performance, housing price variations, sales trends, property characteristics, and economic indicators.

This project helped strengthen practical skills in SQL querying, data preparation, data analysis, DAX, and Power BI dashboard development.

---

**Author:** Preetham Chinthakindi

**Tools:** SQL Server | SSMS | Power BI | Power Query | DAX
