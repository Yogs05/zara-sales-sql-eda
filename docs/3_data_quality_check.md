# Data Quality Check

## Data Quality Check – Missing Values

### Objective
The objective of this check is to ensure data completeness before performing exploratory data analysis, with a focus on fields that directly impact sales and pricing insights.

### Methodology
Columns were categorized into critical, contextual, and descriptive groups based on their analytical importance. Missing values were identified using SQL conditional aggregation (`COUNT(*) FILTER`).

### Findings
Out of 20,252 records:
- 1 missing value was found in the `name` column
- 2 missing values were found in the `description` column
- No missing values were found in other critical columns such as `product_id`, `price`, and `sales_volume`

### Interpretation
The missing value in the `name` column represents less than 0.01% of the dataset and does not significantly impact analysis.  
Missing values in `description` occur in descriptive metadata and do not affect numerical or categorical EDA.

### Handling Decision
No imputation or row removal was applied. Records were retained to preserve data integrity and avoid unnecessary data loss.

### Conclusion
The dataset demonstrates high completeness in critical analytical fields and is suitable for further exploratory analysis.

## Duplicate Check – Product ID

### Objective
The objective of this check is to ensure that each product is uniquely represented in the dataset and to prevent double counting during sales analysis.

### Methodology
Duplicate records were identified by grouping rows based on `product_id` and checking for counts greater than one.

### Findings
No duplicate values were found in the `product_id` column.

### Interpretation
This result confirms that each record corresponds to a unique product, ensuring entity integrity and reliable aggregation of sales and pricing metrics.

### Handling Decision
No deduplication was required.

### Conclusion
The dataset demonstrates strong identifier integrity and is suitable for further exploratory data analysis.

## Value Validation – Price

### Objective
The objective of this check is to validate the logical consistency of pricing data, as product prices should not contain negative values in a retail dataset.

### Methodology
Records were checked for invalid price values by filtering rows where `price` is less than zero.

### Findings
No negative values were found in the `price` column.

### Interpretation
This confirms that the pricing data is logically valid and does not contain fundamental data entry errors.

### Handling Decision
No correction or filtering was required.

### Conclusion
The `price` column is suitable for further exploratory and comparative analysis.

