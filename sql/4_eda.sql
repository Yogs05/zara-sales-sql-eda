
-- how many products, categories, seasons, min, max, avg price in the data?
SELECT
    COUNT(*) AS total_products,
    COUNT(DISTINCT product_category) AS total_categories,
    COUNT(DISTINCT season) AS total_seasons,
    MIN(price) AS min_price,
    MAX(price) AS max_price,
    AVG(price) AS avg_price
FROM zara_products;

-- selecting what that only product category is in the data
SELECT DISTINCT product_category FROM zara_products;


-- what are top products have the highest sales volume?
SELECT name, SUM(sales_volume) AS TOTAL_SALES_VOLUME
FROM zara_products
GROUP BY name ORDER BY TOTAL_SALES_VOLUME DESC;

-- analyzing the relationship between price and sales volume
SELECT
    CASE
        WHEN price < 30 THEN 'Cheap'
        WHEN price BETWEEN 30 AND 70 THEN 'Mid-range'
        ELSE 'Expensive'
    END AS price_range,
    COUNT(*) AS product_count,
    AVG(sales_volume) AS avg_sales
FROM zara_products
GROUP BY price_range
ORDER BY avg_sales DESC;

-- Analyzing promotion effectiveness

SELECT
    Promotion,
    AVG(sales_volume) AS avg_sales
FROM zara_products
GROUP BY Promotion;

-- Analyzing seasonal trends
SELECT
    season,
    AVG(sales_volume) AS avg_sales
FROM zara_products
GROUP BY season
ORDER BY avg_sales DESC;

-- Analyzing section performance
SELECT
    section,
    AVG(sales_volume) AS avg_sales
FROM zara_products
GROUP BY section
ORDER BY avg_sales DESC;

-- Analyzing material performance
SELECT
    material,
    AVG(sales_volume) AS avg_sales
FROM zara_products
GROUP BY material
ORDER BY avg_sales DESC;

-- analyzing how the product position affects sales volume

SELECT product_position,
    AVG(sales_volume) AS avg_sales
FROM zara_products
GROUP BY product_position
ORDER BY avg_sales DESC;









