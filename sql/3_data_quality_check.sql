-- look for the content of the zara_products table
SELECT * FROM zara_products;

--look for the total number of rows in the zara_products table

SELECT COUNT(*) AS total_rows
FROM zara_products;


-- Critical columns: must be complete for reliable analysis
SELECT
    COUNT(*) FILTER (WHERE product_id IS NULL)        AS missing_product_id,
    COUNT(*) FILTER (WHERE name IS NULL)                AS missing_name,
    COUNT(*) FILTER (WHERE price IS NULL)               AS missing_price,
    COUNT(*) FILTER (WHERE sales_volume IS NULL)      AS missing_sales_volume,
    COUNT(*) FILTER (WHERE product_category IS NULL)  AS missing_product_category
FROM zara_products;

-- Contextual columns: support analysis but not core metrics
SELECT
    COUNT(*) FILTER (WHERE promotion IS NULL)   AS missing_promotion,
    COUNT(*) FILTER (WHERE seasonal IS NULL)    AS missing_seasonal,
    COUNT(*) FILTER (WHERE season IS NULL)      AS missing_season,
    COUNT(*) FILTER (WHERE section IS NULL)     AS missing_section,
    COUNT(*) FILTER (WHERE brand IS NULL)       AS missing_brand,
    COUNT(*) FILTER (WHERE terms IS NULL)       AS missing_terms
FROM zara_products;

-- Descriptive / metadata columns: informational
SELECT
    COUNT(*) FILTER (WHERE description IS NULL)       AS missing_description,
    COUNT(*) FILTER (WHERE material IS NULL)          AS missing_material,
    COUNT(*) FILTER (WHERE origin IS NULL)            AS missing_origin,
    COUNT(*) FILTER (WHERE url IS NULL)               AS missing_url,
    COUNT(*) FILTER (WHERE currency IS NULL)          AS missing_currency,
    COUNT(*) FILTER (WHERE product_position IS NULL) AS missing_product_position
FROM zara_products;

--checking for duplicate product_ids
SELECT product_id, COUNT(*)
FROM zara_products
GROUP BY product_id
HAVING COUNT(*) > 1;

--checking the price column for negative values
SELECT *
FROM zara_products
WHERE price <= 0;


