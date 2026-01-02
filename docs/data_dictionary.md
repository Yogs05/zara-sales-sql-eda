# Data Dictionary – Zara Product Sales Dataset

## Dataset Overview
This data dictionary describes the structure and meaning of each column in the
Zara Product Sales dataset used for **exploratory data analysis (EDA) using SQL**.

The dataset contains product-level information for Zara items and is analyzed
in its **original distribution** to preserve real-world category proportions
and sales behavior.

- Source: Kaggle
- Granularity: Product-level
- Brand: Zara
- Purpose: Descriptive analytics and business insight generation
- Data format: Semicolon-separated values (CSV)

---

## Table: zara_products


| Column Name | Data Type | Description | Example |
|------------|----------|-------------|---------|
| product_id | INTEGER | Unique identifier assigned to each product | 185102 |
| product_position | TEXT | Website placement category or aisle where the product appears | Aisle |
| promotion | TEXT | Indicates whether the product is under promotion (`Yes` / `No`) | Yes |
| product_category | TEXT | Broad product group classification | clothing |
| seasonal | TEXT | Indicates whether the product is seasonal (`Yes` / `No`) | Yes |
| sales_volume | INTEGER | Number of units sold or sales count indicator | 1243 |
| brand | TEXT | Brand name | Zara |
| url | TEXT | Full URL of the product page | https://www.zara.com/... |
| name | TEXT | Official product name | BASIC PUFFER JACKET |
| description | TEXT | Detailed product description | Puffer jacket made of tear-resistant... |
| price | NUMERIC | Listed product price | 78.99 |
| currency | TEXT | Currency code of the listed price | USD |
| terms | TEXT | Product subcategory or keyword tag | jackets |
| section | TEXT | Target customer segment or store section | MAN |
| season | TEXT | Season label associated with the product | Winter |
| material | TEXT | Primary material composition | Polyester |
| origin | TEXT | Country of manufacture | Brazil |

---

## Column Interpretation Notes

- **product_position**  
  Represents the product’s placement group on the website (e.g., aisle-level listing),
  not a numerical rank.

- **promotion**  
  Stored as text (`Yes` / `No`) and may require transformation to boolean for analysis.

- **seasonal**  
  Indicates whether the product is considered seasonal according to dataset labeling.

- **sales_volume**  
  Represents relative sales quantity and should be interpreted as a proxy for demand,
  not verified transaction data.

- **terms**  
  Used as a product tag or subcategory (e.g., jackets, trousers).

- **section**  
  Denotes the target customer group (e.g., MAN, WOMAN, KIDS).

---

## Data Integrity and Scope Notes

- The dataset is analyzed **in its original form**, without resampling or rebalancing.
- Category and season distributions reflect inherent dataset characteristics.
- Price values are stored in a single currency per record and are not normalized across regions.
- Product position and promotion status are treated as static attributes.

---

## Analytical Intent

This dataset supports:
- Category and section-level sales exploration
- Seasonal demand analysis
- Promotion impact assessment
- Product material and origin insights

All analysis focuses on **relative comparisons and descriptive trends** rather than
absolute commercial performance.