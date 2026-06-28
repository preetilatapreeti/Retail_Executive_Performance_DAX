# **Data Dictionary & Methodology**

## **Dataset Overview**

The retail\_sales\_dataset.csv contains point-of-sale transactional data, capturing customer demographics alongside product and revenue details. The data is processed via the Project4-stg\_retail\_sales.sql script into a clean, analytics-ready view (vw\_retail\_sales\_clean).

## **Column Definitions**

*Note: Below are the standard fields tracked and analyzed within this dataset.*

| Column Name | Data Type | Description |
| :---- | :---- | :---- |
| Transaction\_ID | String | Unique identifier for each retail transaction |
| Date | Date | The date the transaction occurred |
| Customer\_ID | String | Unique identifier for the customer |
| Gender | String | Gender demographic of the purchasing customer |
| Age | Integer | Age of the purchasing customer |
| Product\_Category | String | High-level category of the item sold (e.g., Electronics, Clothing, Beauty) |
| Quantity | Integer | Number of units purchased in the transaction |
| Price\_per\_Unit | Float | The retail price per individual unit |
| Total\_Amount | Float | Total transaction value (Quantity \* Price\_per\_Unit) |

## **Engineered Business Metrics (DAX/Calculations)**

To provide executive-level visibility and actionable insights, the following Key Performance Indicators (KPIs) were formulated within the Power BI dashboard:

* **Total Revenue:** The sum of Total\_Amount across all recorded transactions.  
* **Total Transactions:** A distinct count of Transaction\_ID to measure store footfall and conversion volume.  
* **Average Transaction Value (ATV):** Calculated as Total Revenue / Total Transactions, used to measure the average spend per checkout.  
* **Items Per Customer (IPC):** Total Quantity divided by Total Transactions to measure basket size.

## **Strategic Application**

This data foundation allows retail executives to:

* Evaluate product category profitability to allocate marketing and procurement budgets effectively.  
* Tailor promotional campaigns to the specific demographics (Age/Gender) driving the highest lifetime value.  
* Optimize inventory planning based on historical transaction trends and volume demands.