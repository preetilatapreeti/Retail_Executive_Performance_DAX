USE stg_retail_sales;

CREATE OR REPLACE VIEW vw_retail_sales_clean AS
SELECT
    `Transaction ID` AS transaction_id,
    STR_TO_DATE(`Date`, '%Y-%m-%d') AS full_date,
    CAST(DATE_FORMAT(STR_TO_DATE(`Date`, '%Y-%m-%d'), '%Y%m%d') AS SIGNED) AS date_key,
    YEAR(STR_TO_DATE(`Date`, '%Y-%m-%d')) AS sale_year,
    QUARTER(STR_TO_DATE(`Date`, '%Y-%m-%d')) AS quarter_no,
    CONCAT('Q', QUARTER(STR_TO_DATE(`Date`, '%Y-%m-%d'))) AS quarter_label,
    MONTH(STR_TO_DATE(`Date`, '%Y-%m-%d')) AS month_no,
    DATE_FORMAT(STR_TO_DATE(`Date`, '%Y-%m-%d'), '%M') AS month_name,
    DATE_FORMAT(STR_TO_DATE(`Date`, '%Y-%m-%d'), '%b') AS month_short,
    DATE_FORMAT(STR_TO_DATE(`Date`, '%Y-%m-%d'), '%Y-%m') AS year_month_label,
    DAY(STR_TO_DATE(`Date`, '%Y-%m-%d')) AS day_of_month,
    DATE_FORMAT(STR_TO_DATE(`Date`, '%Y-%m-%d'), '%W') AS day_name,
    WEEK(STR_TO_DATE(`Date`, '%Y-%m-%d')) AS week_no,
    TRIM(`Customer ID`) AS customer_id,
    TRIM(`Gender`) AS gender,
    `Age` AS age,
    CASE
        WHEN `Age` < 25 THEN '18-24'
        WHEN `Age` BETWEEN 25 AND 34 THEN '25-34'
        WHEN `Age` BETWEEN 35 AND 44 THEN '35-44'
        WHEN `Age` BETWEEN 45 AND 54 THEN '45-54'
        WHEN `Age` BETWEEN 55 AND 64 THEN '55-64'
        ELSE '65+'
    END AS age_band,
    TRIM(`Product Category`) AS product_category,
    `Quantity` AS quantity,
    `Price per Unit` AS price_per_unit,
    `Total Amount` AS total_amount,
    CASE
        WHEN `Quantity` = 0 THEN NULL
        ELSE ROUND(`Total Amount` / `Quantity`, 2)
    END AS derived_unit_price,
    CASE
        WHEN `Total Amount` >= 1000 THEN 'High Value'
        WHEN `Total Amount` >= 300 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_value_band
FROM stg_retail_sales.retail_sales_dataset;

SELECT * FROM vw_retail_sales_clean;

