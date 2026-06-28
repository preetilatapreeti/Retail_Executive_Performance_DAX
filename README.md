# **Retail Executive Performance Analysis**

![Project overview](assets/dashboard_preview.png)

## **Overview**

This project analyzes retail sales transaction data to provide high-level executive insights into revenue generation, customer demographics, and product performance. Using SQL for data staging and Power BI for interactive visualization, it highlights sales health, optimizes inventory decisions, and targets key customer segments.

## **Project Structure**

* `README.md` — project documentation  
* `.gitignore` — repository ignore rules (if applicable)  
* `raw_data/` — raw transaction dataset  
  * `retail_sales_dataset.csv`  
* `clean_data/` — cleaned and processed dataset ready for BI  
  * `vw_retail_sales_clean.csv`  
* `sql/` — SQL scripts for data preparation  
  * `Project4-stg_retail_sales.sql`  
* `assets/` — project assets and preview images  
  * `Screenshot 2026-06-28 at 13.20.16.png`  
* `report/` — interactive Power BI report files  
  * `Retail Executive Performance Dashboard.pbix`  
* `docs/` — supporting documentation  
  * `data_dictionary.md`

## **Key Findings**

* **Revenue Tracking** — Comprehensive tracking of total sales and profitability across multiple retail categories.  
* **Demographic Insights** — Analyzes purchasing behavior segmented by age and gender to identify valuable customer cohorts.  
* **Product Performance** — Highlights top-performing and slow-moving product categories to drive inventory decisions.  
* **Sales Trends** — Identifies seasonal and temporal patterns in transaction volumes to aid operational forecasting.

## **Dataset**

The dataset contains granular point-of-sale (POS) records featuring customer demographics, transactional quantities, and financial indicators. For full column definitions and methodology, see `docs/data_dictionary.md`.

## **SQL — Data Preparation**

The SQL script (`Project4-stg_retail_sales.sql`) manages the ETL process:

* Cleanses the raw `retail_sales_dataset.csv` data.  
* Creates a clean staging view (`vw_retail_sales_clean`) optimized for Power BI.  
* Engineers foundational features necessary for time-series and demographic analysis.

## **Power BI Report**

The interactive executive dashboard includes:

* High-level KPIs (Total Revenue, Transaction Volume, Average Transaction Value)  
* Revenue distribution across product categories and customer profiles  
* Temporal sales trajectories for strategic planning

## **How to View**

### **Option A — Power BI Service (Web/Mac)**

1. Go to app.powerbi.com and sign in.  
2. Navigate to your workspace.  
3. Upload the `.pbix` file from the `report/` folder.

### **Option B — Power BI Desktop (Windows)**

1. Open Power BI Desktop.  
2. Open `report/Retail Executive Performance Dashboard.pbix`.

## **Getting Started**

### **Prerequisites**

* Power BI account or Power BI Desktop installation  
* SQL Database (e.g., MySQL/PostgreSQL) if recreating the data staging pipeline  
* Git for cloning the repository

### **Setup**

```bash
git clone [https://github.com/preetilatapreeti/Retail_executive_performance.git](https://github.com/preetilatapreeti/Retail_executive_performance.git)  
cd Retail_executive_performance
```

## **Tools & Technologies**

- Power BI — dashboards, visualization, and data modeling
- Data modeling and analytics from CSV data
- Git / GitHub — version control and repository management

## **License**

This project is intended for educational and portfolio use.

## **Author**

Preeti Lata
