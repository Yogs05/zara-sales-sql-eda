# Exploratory Data Analysis

## Dataset Overview

### Question
What is the overall structure and basic characteristics of the Zara product dataset?

### Key Findings
- The dataset contains **20,252 products**.
- All products belong to a single category: **clothing**.
- Products are distributed across **4 seasons**.
- Product prices range from **12.00** to **134.99**.
- The **average price** is approximately **41.95**.

### Interpretation
The dataset represents a large-scale apparel-only product catalog, allowing for detailed intra-category analysis rather than cross-category comparisons.  
The wide price range suggests the presence of both entry-level and premium products, while the average price indicates a mid-range pricing strategy typical of fast-fashion retailers such as Zara.

The presence of four seasons enables meaningful seasonal trend analysis in pricing and sales performance.

### Implications for Further Analysis
Given the dataset structure, subsequent EDA will focus on:
- Price distribution and price–sales relationships
- Seasonal patterns in sales volume
- The impact of promotions on product performance
- Differences across materials and customer sections within the clothing category

## Top-Selling Products by Sales Volume

### Question
Which products achieve the highest sales volume in the dataset?

### Method 
Products were ranked based on total sales volume, and the top products were selected for analysis.

### Key Findings
The top-selling products are dominated by outerwear items such as jackets, bombers, and overshirts.  
The highest-selling product, *PLAID OVERSHIRT*, significantly outperforms other items in terms of sales volume with the total sales of 9119 while the second highest is *FAUX SUEDE BOMBER JACKET* with thet total saled of 6237 followed by third and fourth products which have the total sales of around 6000, this showed how dominant is *FAUX SUEDE BOMBER JACKET* compared to other products.

### Interpretation  
The dominance of jackets and overshirts among top-selling products suggests strong demand for **outerwear**, likely influenced by seasonal factors and consumer preferences for layered clothing.  
Additionally, materials such as faux leather and suede appear frequently among top performers, indicating a preference for premium-looking materials at accessible price points.

### Implications for Analysis
Further analysis will explore whether these top-selling products are concentrated in specific seasons, price ranges, or promotional strategies.

## Price Range vs Sales Volume

### Question 
How does product price range affect average sales volume?

### Method  
Products were grouped into three price ranges:  
- Cheap (<30)  
- Mid-range (30–70)  
- Expensive (>70)  

Average sales volume and product counts were calculated for each group.

### Key Findings
- Cheap products have the highest average sales volume (~1,170 units).  
- Mid-range products follow with an average of ~1,079 units.  
- Expensive products show the lowest average sales volume (~916 units).  
- Cheap and mid-range products together account for the majority of product offerings.

### Interpretation  
Contrary to my initial expectation that mid-range products would dominate sales, lower-priced items exhibit the highest average sales volume.  
This suggests that price sensitivity plays a significant role in customer purchasing behavior, where affordability leads to higher demand.

The lower average sales of expensive products indicates that premium-priced items may cater to a narrower customer segment.

### Implications for Analysis
Further analysis will explore whether promotional strategies or seasonal factors amplify sales for lower-priced products, and whether certain product types disproportionately influence this pattern.

## Promotion vs Sales Volume

### Question  
Does product promotion influence sales volume?

### Method 
Products were grouped based on promotion status (Yes / No).  
The average sales volume was calculated for each group.

### Key Findings  
- Products without promotion have an average sales volume of ~872 units.  
- Products with promotion show a significantly higher average sales volume of ~1,412 units.  

### Interpretation
Promotional activities have a strong positive impact on sales volume.  
On average, promoted products sell approximately 60% more units than non-promoted products.

This indicates that promotions effectively lower purchasing barriers and increase customer demand.

## Season vs Average Sales Volume

### Objective
This analysis aims to evaluate the relationship between **season** and **average sales volume** to determine whether product sales are significantly influenced by seasonal factors.

### Method
Average sales volume was calculated by grouping the data based on the `season` column and computing the mean of `sales_volume` for each season.

### Results
The aggregated results are as follows:

| Season | Average Sales Volume |
|--------|----------------------|
| Summer | 1184.59 |
| Winter | 1174.61 |
| Spring | 1046.22 |
| Autumn | 1042.82 |

### Key Findings
- **Summer** shows the highest average sales volume, followed closely by **Winter**.
- **Spring** and **Autumn** exhibit relatively lower average sales volumes.
- The overall variation in average sales across seasons is **moderate**, indicating no extreme seasonal dependency.

### Business Insight
The relatively balanced sales performance across seasons suggests that product demand in this dataset is **not strongly driven by seasonality**. Instead, other factors such as **pricing strategy, promotions, and product positioning** may have a greater impact on sales volume. This implies that inventory and sales strategies can remain relatively stable throughout the year, with slight emphasis on Summer and Winter periods.

## Section vs Average Sales Volume

### Objective
This analysis examines the relationship between **customer section** (`MAN` and `WOMAN`) and **average sales volume** to identify differences in sales performance across target segments.

### Method
The data was grouped by the `section` column, and the average of `sales_volume` was calculated for each section.

### Results
The aggregated results are as follows:

| Section | Average Sales Volume |
|--------|----------------------|
| WOMAN  | 1136.35 |
| MAN    | 1023.64 |

### Key Findings
- Products in the **WOMAN** section have a **higher average sales volume** compared to those in the **MAN** section.
- The difference suggests stronger demand or higher purchase frequency in the WOMAN segment.

### Business Insight
The higher average sales volume in the WOMAN section indicates that this segment may be more responsive to product offerings, pricing, or promotions. From a business perspective, this insight suggests prioritizing **inventory allocation, marketing campaigns, and product launches** toward the WOMAN section to maximize sales performance, while further analysis can be conducted to optimize strategies for the MAN segment.

## Material vs Average Sales Volume

### Objective
This analysis aims to understand how **product material composition** influences **average sales volume**, and to identify materials associated with stronger sales performance.

### Method
The data was grouped by the `material` column, and the average of `sales_volume` was calculated for each material. Materials with higher average sales indicate stronger market demand.

### Results
The analysis shows that the **average sales volume across different materials is relatively similar**, with values ranging approximately between **1060 and 1125**. No material demonstrates a substantially higher or lower average sales compared to others, indicating minimal variation across material types.

### Key Findings
- The differences in average sales volume between materials are **not statistically significant**.
- No single material consistently outperforms others in driving higher sales.
- This suggests that **material choice alone does not strongly influence sales performance** in this dataset.

### Business Insight
Since material does not appear to be a key driver of sales volume, business decisions should not prioritize material selection solely for sales optimization. Instead, material choices should focus on **cost efficiency, durability, sustainability, and brand positioning**. Other factors such as **pricing strategy, promotions, product design, and target segment** are likely to have a stronger impact on sales performance and should be emphasized in strategic planning.


## Product Position vs Average Sales Volume

### Objective
This analysis evaluates whether **product position** (e.g., placement category or aisle on the website) has a significant impact on **average sales volume**.

### Method
The data was grouped by the `product_position` column, and the average of `sales_volume` was calculated for each position category. The results were then compared to identify meaningful differences in sales performance.

### Results
The analysis shows that **average sales volumes across different product positions are relatively similar**, with no position demonstrating a clear or dominant advantage. Variations between positions exist but remain within a narrow range.

### Key Findings
- No product position consistently produces significantly higher average sales.
- Differences in sales volume across positions are **minor and not substantial enough** to indicate a strong effect.
- Product position alone does not appear to be a primary driver of sales performance in this dataset.

### Interpretation Note: Product Position Variable

Although the dataset includes a `product_position` variable described using physical retail terms (e.g., *Aisle*, *End-cap*, *Front of Store*), the presence of online-specific attributes such as product URLs suggests that this dataset does not represent a purely physical store environment.

Given that the dataset was constructed by combining multiple public sources and includes engineered features, it is likely that `product_position` serves as a **proxy for product visibility** rather than an actual measured in-store placement. As a result, the lack of a significant relationship between product position and sales volume is expected and should be interpreted with caution.

This variable may not fully capture real customer exposure or browsing behavior, which limits its explanatory power in sales performance analysis.


### Business Insight
The lack of significant sales variation across product positions suggests that **website placement alone is insufficient to drive higher sales**. This implies that other factors—such as **pricing, promotions, product appeal, and brand strength**—play a more influential role in purchasing decisions. From a strategic perspective, businesses should focus on optimizing these higher-impact factors rather than relying solely on product positioning to increase sales.

## Conclusion & Strategic Recommendations

### Executive Summary
The comprehensive analysis of the Zara product dataset reveals that **economic incentives (pricing and promotions)** are the strongest drivers of sales volume, significantly outweighing intrinsic product attributes like material composition or shelf positioning. While the product catalog is diverse, customer demand is highly concentrated in accessible price points, specific categories (outerwear), and the women's segment.

### Key Drivers of Sales Performance
Based on the data, the following factors have the most substantial positive impact on sales volume:
* **Affordability:** There is a clear inverse relationship between price and sales volume. Products priced under **30** achieve the highest turnover, indicating a highly price-sensitive customer base.
* **Promotional Activity:** Promotions are a critical volume driver, boosting average sales by approximately **60%**. This suggests that "deal-seeking" is a primary consumer behavior in this market.
* **Category Dominance:** Outerwear items (Over-shirts, Bomber Jackets) dominate the top-selling list, outperforming other clothing types significantly.
* **Customer Segment:** The **WOMAN** section consistently generates higher average sales volume per product than the MAN section.

### Neutral / Low-Impact Factors
Contrary to common retail assumptions, the following factors showed minimal variance in average sales volume:
* **Material Composition:** No specific fabric type holds a significant sales advantage over others.
* **Product Position:** Visibility/positioning categories (likely proxies in this dataset) do not correlate with sales performance.
* **Seasonality:** Sales volume is relatively stable year-round, with only a slight uptick in Summer and Winter, suggesting effective inventory smoothing or consistent demand.

### Business Recommendations
To maximize revenue and efficiency based on these findings:

1.  **Pricing Strategy:** Maintain a robust inventory of entry-level and mid-range products (<70) to drive volume. Reserve premium pricing strategies for niche collections, as they naturally command lower volume.
2.  **Aggressive Promotional Tactics:** Since customers are highly responsive to discounts, use targeted promotions as the primary lever to clear slow-moving inventory or boost sales during lower-traffic periods (Spring/Autumn).
3.  **Inventory Allocation:** Prioritize stock depth for **Outerwear** and the **WOMAN** section. These are the "safe bets" for high turnover.
4.  **Cost Efficiency in Production:** Since material type does not significantly drive sales volume, focus material sourcing decisions on cost-efficiency and durability rather than perceived luxury, unless aiming for a specific brand-building exercise.