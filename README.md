# Week 2 Data Analytics: Retail Diwali Sales Analysis

## Overview
This project analyses retail sales made during Diwali to see who buys, where they are and what they buy. It uses Excel for cleaning and statistics, SQL for querying and Power BI for the dashboard.

## Objectives
- Clean the raw sales data.
- Summarise age, orders and sales amount.
- Compare sales by gender, age group, state, zone, occupation and product category.
- Present the results in an interactive dashboard.

## Tools
Microsoft Excel, SQL, Power BI and Python (Google Colab).

## Dataset
`Raw_Dataset.csv` has 11,251 rows and 15 columns (Latin-1 encoding).

| Column | Meaning |
|---|---|
| User_ID, Cust_name | Customer ID and name |
| Product_ID, Product_Category | Product ID and category |
| Gender, Age, Age Group | Customer demographics |
| Marital_Status | Coded as 0 or 1 |
| State, Zone | Customer location |
| Occupation | Customer's line of work |
| Orders, Amount | Number of orders and sales value |
| Status, unnamed1 | Empty columns |

## Data cleaning
1. Removed the empty `Status` and `unnamed1` columns.
2. Removed 12 rows with a missing `Amount`, leaving 11,239 rows.
3. Renamed `Age Group` to `Age_Group`.

8 rows are exact repeats. They were kept, because the data has no order ID to show whether they are true duplicates.

## Folder structure
```
Week_2_Data_Analytics_Internship/
├── README.md
├── 01_Dataset/
│   ├── Raw_Dataset.csv
│   └── Dataset_Source.txt
├── 02_Excel_Analysis/
│   ├── Cleaned_Dataset.xlsx
│   └── Statistical_Analysis.xlsx
├── 03_SQL_Analysis/
│   ├── Retail_Sales_Queries.sql
│   └── SQL_Query_Results.pdf
├── 04_PowerBI_Dashboard/
│   ├── Retail_Sales_Dashboard.pbix
│   └── Dashboard_Screenshot.png
└── 05_Project_Documentation/
    └── Project_Summary.pdf
```

## Key findings
- Total sales: 106.25M from 11,239 records and 27,981 orders.
- Unique customers: 3,752. Unique products: 2,350.
- Leading gender by sales: F (70.0%).
- Leading age group by sales: 26-35 (40.1%).
- Leading state by sales: Uttar Pradesh (18.2%).
- Leading zone by sales: Central (39.2%).
- Leading occupation by sales: IT Sector (13.9%).
- Leading product category by sales: Food (31.9%).

| State | Sales | Share |
|---|---:|---:|
| Uttar Pradesh | 19,374,968 | 18.2% |
| Maharashtra | 14,427,543 | 13.6% |
| Karnataka | 13,523,540 | 12.7% |
| Delhi | 11,603,819 | 10.9% |
| Madhya Pradesh | 8,101,142 | 7.6% |

| Product Category | Sales | Share |
|---|---:|---:|
| Food | 33,933,884 | 31.9% |
| Clothing & Apparel | 16,495,019 | 15.5% |
| Electronics & Gadgets | 15,643,846 | 14.7% |
| Footwear & Shoes | 15,575,209 | 14.7% |
| Furniture | 5,440,052 | 5.1% |

| Occupation | Sales | Share |
|---|---:|---:|
| IT Sector | 14,755,079 | 13.9% |
| Healthcare | 13,034,587 | 12.3% |
| Aviation | 12,602,298 | 11.9% |
| Banking | 10,770,611 | 10.1% |
| Govt | 8,517,212 | 8.0% |

| Age Group | Sales | Share |
|---|---:|---:|
| 26-35 | 42,613,444 | 40.1% |
| 36-45 | 22,144,995 | 20.8% |
| 18-25 | 17,240,732 | 16.2% |
| 46-50 | 9,207,844 | 8.7% |
| 51-55 | 8,261,477 | 7.8% |

## Dashboard
![Dashboard](04_PowerBI_Dashboard/Dashboard_Screenshot.png)

It shows sales by state, a gender split, headline cards, a chart by occupation and age group, and filters for product, state, gender, zone and age.

## How to run
1. Open `Cleaned_Dataset.xlsx` to view the cleaned data.
2. Open `Statistical_Analysis.xlsx` for count, mean, median, mode, minimum, maximum and standard deviation.
3. Import the cleaned data as `retail_sales` and run `Retail_Sales_Queries.sql`. The saved results were produced in SQLite.
4. Open the `.pbix` file in Power BI Desktop.

## Notebook
[Preprocessing practice snippets](https://colab.research.google.com/drive/1go06l5UGx8O1Dzdf-cMehghLWsOTXUj5)
