/* =========================================================
   SUPERSTORE ANALYTICS SQL
   Dataset columns (validated):
   Ship Mode, Segment, Country, City, State, Postal Code,
   Region, Category, Sub-Category, Sales, Quantity,
   Discount, Profit
   ========================================================= */


/* =========================================================
   1. TABLE CREATION
   ========================================================= */

DROP TABLE IF EXISTS superstore;

CREATE TABLE superstore (
    "Ship Mode" TEXT,
    Segment TEXT,
    Country TEXT,
    City TEXT,
    State TEXT,
    "Postal Code" INTEGER,
    Region TEXT,
    Category TEXT,
    "Sub-Category" TEXT,
    Sales REAL,
    Quantity INTEGER,
    Discount REAL,
    Profit REAL
);


/* =========================================================
   2. KPI QUERIES
   ========================================================= */

-- Total Sales and Total Profit
SELECT
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore;

-- Total Quantity Sold
SELECT
    SUM(Quantity) AS total_quantity
FROM superstore;

-- Average Discount
SELECT
    ROUND(AVG(Discount), 2) AS average_discount
FROM superstore;


/* =========================================================
   3. CATEGORY ANALYSIS
   ========================================================= */

-- Category-wise Sales
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS total_sales
FROM superstore
GROUP BY Category
ORDER BY total_sales DESC;

-- Category-wise Profit
SELECT
    Category,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY Category
ORDER BY total_profit DESC;


/* =========================================================
   4. REGION ANALYSIS
   ========================================================= */

-- Region-wise Profitability
SELECT
    Region,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY Region
ORDER BY total_profit DESC;

-- Region-wise Sales
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS total_sales
FROM superstore
GROUP BY Region
ORDER BY total_sales DESC;


/* =========================================================
   5. SEGMENT ANALYSIS
   ========================================================= */

-- Segment-wise Sales Contribution
SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS total_sales
FROM superstore
GROUP BY Segment
ORDER BY total_sales DESC;

-- Segment-wise Profit
SELECT
    Segment,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY Segment
ORDER BY total_profit DESC;


/* =========================================================
   6. SUB-CATEGORY PERFORMANCE (VERY IMPORTANT)
   ========================================================= */

-- Sales & Profit by Sub-Category
SELECT
    "Sub-Category",
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY "Sub-Category"
ORDER BY total_sales DESC;


/* =========================================================
   7. DISCOUNT IMPACT ANALYSIS
   ========================================================= */

-- Average Profit at each Discount level
SELECT
    Discount,
    ROUND(AVG(Profit), 2) AS avg_profit
FROM superstore
GROUP BY Discount
ORDER BY Discount;

-- High Discount vs Low Discount Comparison
SELECT
    CASE
        WHEN Discount >= 0.3 THEN 'High Discount'
        ELSE 'Low Discount'
    END AS discount_group,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY discount_group;


/* =========================================================
   8. SHIPPING MODE ANALYSIS
   ========================================================= */

-- Sales by Ship Mode
SELECT
    "Ship Mode",
    ROUND(SUM(Sales), 2) AS total_sales
FROM superstore
GROUP BY "Ship Mode"
ORDER BY total_sales DESC;

-- Profit by Ship Mode
SELECT
    "Ship Mode",
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY "Ship Mode"
ORDER BY total_profit DESC;


/* =========================================================
   END OF FILE
   ========================================================= */
