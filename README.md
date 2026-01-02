# 📊 Zara Product Sales Analysis (SQL & Python)

## 📌 Project Overview
This project demonstrates end-to-end **data analysis using SQL and Python**, focusing on exploratory data analysis (EDA) of Zara product sales data.  
The workflow includes **database schema design, data import, data quality checks, SQL-based EDA**, and **Python-based visualization**, following industry best practices for reproducibility and security.

The goal of this project is to showcase:
- SQL proficiency for analytical querying
- Data quality assessment
- Business-oriented insight generation
- Secure and reproducible visualization workflow

---

## 📁 Project Structure

SQL_PORTOFOLIO/
│
├── data/
│ ├── raw/
│   └── Zara_sales_EDA.csv
│
├── sql/
│ ├── 1_create_table.sql
│ ├── 2_import_data.md
│ ├── 3_data_quality_check.sql
│ └── 4_eda_queries.sql
|
├── docs/
│ ├── 3_data_quality_check.md
│ ├── 4_eda.md
│ └── data_dictionary.md
│
├── visualization.ipynb
└── README.md


---

## 🗂 Dataset Description
The dataset contains **20,252 product records** related to Zara clothing products, including:
- Product metadata (name, description, material, origin)
- Pricing information
- Sales volume
- Promotion, seasonality, and section labels

## 🧾 Data Dictionary
A complete description of all columns, data types, and examples is available in:

📄 **`data_dictionary.md`**

---

## 🏗 Database Setup

### Table Creation
A PostgreSQL table was created to store the dataset using explicit data types for analytical consistency.

📄 **`sql/1_create_table.sql`**

---

### Data Import
The dataset was imported from CSV into PostgreSQL using **pgAdmin4** to ensure compatibility across environments and avoid dependency on local CLI tools.

📄 **`sql/2_import_data.md`**

---

## 🔍 Data Quality Check

The following checks were performed using SQL:
- Missing values
- Duplicate `product_id`
- Negative price values

### Key Results
- Missing values:
  - `name`: 1 record
  - `description`: 2 records
- No duplicate `product_id`
- No negative prices detected

Given the negligible proportion of missing values, **no row removal or imputation was applied**.

📄 Detailed explanation: **`3_data_quality_check.md`**

---

## 📊 Exploratory Data Analysis (SQL)

EDA was conducted entirely using SQL queries, focusing on:
- Dataset overview (counts, price statistics)
- Sales distribution by price range
- Promotion effectiveness
- Seasonal trends
- Section, material, and product position analysis

📄 Full analysis and interpretations: **`eda.md`**  
📄 SQL queries: **`sql/4_eda_queries.sql`**

---

### Example: SQL Result Documentation

**Query:**
``` sql
SELECT
    COUNT(*) AS total_products,
    COUNT(DISTINCT product_category) AS total_categories,
    COUNT(DISTINCT season) AS total_seasons,
    MIN(price) AS min_price,
    MAX(price) AS max_price,
    AVG(price) AS avg_price
FROM zara_products; 
```
**Result:**

| Metric           | Value  |
| ---------------- | ------ |
| Total Products   | 20,252 |
| Total Categories | 1      |
| Total Seasons    | 4      |
| Min Price        | 12.00  |
| Max Price        | 134.99 |
| Avg Price        | 41.95  |

## Data Visualization (Python)

The data visualizations were created using Python with the **pandas** and **matplotlib** libraries in the `visualization.ipynb` notebook.

### Visualization Approach

To ensure security and prevent exposure of database credentials:

- **SQL** was used for initial data exploration, aggregation, and analysis directly on the database.
- **Python** visualizations load the data directly from the `data/raw/` folder.

This approach provides several benefits:
- Database credentials remain secure and are never included in the public repository.
- Visualizations are easily reproducible by others.
- Clear separation between data processing/analysis and visual presentation.

## Key Visualizations

The following visualizations were produced:
- Top products by sales volume

- Sales by price range

- Promotion impact

- Seasonal sales patterns

- Section and material comparisons

- Product Positioning Performance

## 📊 Visualization Notebook

All code used to generate the visualizations can be found in:  
[visualization.ipynb](visualization.ipynb)

You can run this notebook locally once the processed data files are available in the `data/raw/` directory.

##  Key Insights Summary

The analysis of the sales dataset revealed several key findings:

- **Single Product Category**  
  The entire dataset covers only one product category: *clothing*.

- **Promotions Boost Sales**  
  Promotional periods consistently show an increase in average sales volume.

- **Moderate Price Influence**  
  Price range has a moderate impact on sales volume.

- **Limited Seasonality Effect**  
  Seasonal patterns have only a minor influence on overall sales performance.

- **Material and Position Not Significant**  
  Product material and product position do not significantly affect sales. This is likely due to these features being synthetically constructed rather than reflecting real exposure or merchandising data.

## Limitations

This analysis has several important limitations:

- Product position uses physical-store terminology (e.g., aisle, end-cap), serving primarily as a proxy rather than actual visual exposure or merchandising data.
- The dataset lacks customer-level information or behavioral data.
- Sales volume may be influenced by unobserved external factors such as additional marketing campaigns or inventory availability.

## Future Work

Potential next steps to extend this analysis:

- Incorporate customer behavior data if it becomes available.
- Conduct formal statistical significance testing for key findings.
- Expand the analysis into predictive modeling (e.g., sales forecasting).
- Perform comparative analysis across multiple brands or product categories.

## 🛠 Tools & Technologies

| Category                  | Tools / Technologies                  |
|---------------------------|---------------------------------------|
| Database                  | PostgreSQL                            |
| Analysis & Visualization  | Python (pandas, matplotlib)           |
| Development Environment   | VS Code, pgAdmin                      |
| Documentation             | Markdown                              |

## 👤 Author

**Prayoga Permana**  
Aspiring Data Scientist / Data Analyst  

**Skills**: SQL • Python • Data Analysis • Data Visualization

---
*Thank you for reading this analysis summary!*