# 2_import_data.md

# Step 2: Importing Raw Data into PostgreSQL

In this step, we load the raw dataset `Zara_sales_EDA.csv` into the `zara_products` table that was created in the previous step.

## Dataset Overview
- **File**: `Zara_sales_EDA.csv`
- **Location**: `data/raw/Zara_sales_EDA.csv`
- **Characteristics**:
  - Semicolon (`;`) delimited (common in European-format CSVs)
  - First row contains column headers
  - Contains product details such as name, description, price, currency, terms, section, season, material, and origin

## Import Method: pgAdmin 4 (Recommended for Portfolio)

For this portfolio project, the data was imported using **pgAdmin 4**, the official graphical administration tool for PostgreSQL. This method is reliable, beginner-friendly, and handles non-standard delimiters (like semicolons) without requiring command-line configuration.

### Step-by-Step Import Process

1. **Launch pgAdmin 4** and connect to your local PostgreSQL server.

2. **Navigate to the target table**:
   - Expand **Servers** → **PostgreSQL 18** (or your server name)
   - Expand **Databases** → **sql_course** (or your database name)
   - Expand **Schemas** → **public** → **Tables**
   - Right-click on **`zara_products`** → **Import/Export Data...**

3. **Configure the Import settings**:
   - Select the **Import** option
   - Click the browse button (**...**) next to **Filename** and select:
   (Full path example: `C:\Users\your_username\path\to\project\data\raw\Zara_sales_EDA.csv`)

- Set the following parameters:
- **Format**: `CSV`
- **Header**: `Yes` (checked)
- **Delimiter**: `;` (semicolon)
- **Quote**: `"` (double quote)
- **Encoding**: `UTF8`

4. **Review and execute**:
- (Optional) Go to the **Columns** tab to verify mapping if needed
- Click **OK** to start the import

5. **Completion**:
- pgAdmin displays a success message with the number of rows imported
- Any potential errors (e.g., data type mismatches) are shown clearly

### Verification Queries

After import, run these queries in pgAdmin's Query Tool to confirm success:

```sql
-- Check total number of rows imported
SELECT COUNT(*) AS total_rows 
FROM zara_products;

-- Preview the first few records
SELECT * 
FROM zara_products 
LIMIT 10;
