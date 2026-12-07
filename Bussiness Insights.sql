 -- Returns Total Sales by yearwise
SELECT
	DATE_PART('Year', ORDER_DATE) AS YEAR,
	DATE_PART('Month', ORDER_DATE) AS Month,
	SUM(SALES_AMOUNT) AS TOTAL_SALES,
	COUNT(DISTINCT CUSTOMER_KEY) AS CUSTOMERS,
	SUM(QUANTITY) AS TOTAL_QUANTITY
FROM GOLD.FACT_SALES
WHERE ORDER_DATE IS not null	
GROUP BY 
DATE_PART('Year', ORDER_DATE),
DATE_PART('Month', ORDER_DATE)
ORDER BY YEAR,Month

-------------------------------------------------------------------------------------------------

--Calcualting total sales per month and total running of sales over time
SELECT
	ORDER_DATE,
	TOTAL_SALES,
	SUM(TOTAL_SALES) OVER (ORDER BY ORDER_DATE) AS RUNNING_SALES
FROM
	(
		SELECT
			DATE_TRUNC('Month', ORDER_DATE) AS ORDER_DATE,
			SUM(SALES_AMOUNT) AS TOTAL_SALES
		FROM GOLD.FACT_SALES
		WHERE ORDER_DATE IS NOT NULL
		GROUP BY DATE_TRUNC('Month', ORDER_DATE)
		order by ORDER_DATE
	)T

-------------------------------------------------------------------------------------------------

--Analyze the yearly performance of products by comparing their sales
--to both the average sales performance of the product and the previous year's sales.


WITH YEARLY_PRODUCT_SALES AS (
SELECT
	EXTRACT(YEAR FROM F.ORDER_DATE ) AS YEARLY,
	P.PRODUCT_NAME,
	SUM(F.SALES_AMOUNT) as CURRENT_SALES
FROM GOLD.FACT_SALES F
	LEFT JOIN GOLD.DIM_PRODUCTS P
	ON F.PRODUCT_KEY = P.PRODUCT_KEY
	WHERE F.ORDER_DATE IS NOT NULL
GROUP BY EXTRACT(YEAR FROM F.ORDER_DATE ), P.PRODUCT_NAME
 ) 

SELECT *,
	ROUND(AVG(CURRENT_SALES) OVER ( PARTITION BY PRODUCT_NAME )) AS AVG_SALES,
	CURRENT_SALES - ROUND(AVG(CURRENT_SALES) OVER ( PARTITION BY PRODUCT_NAME ))  AS AVG_SALES_DIFF,
	LAG(CURRENT_SALES) OVER ( PARTITION BY PRODUCT_NAME order by YEARLY) AS PREV_SALES
FROM YEARLY_PRODUCT_SALES
ORDER BY
	PRODUCT_NAME,YEARLY

-------------------------------------------------------------------------------------------------

-- Which Catrgory contributes the most to  overall sales?

WITH CATEGORY_SALES AS (
		SELECT
		CATEGORY,
		SUM(F.SALES_AMOUNT) AS TOTAL_SALES,
		FROM GOLD.FACT_SALES F
		LEFT JOIN GOLD.DIM_PRODUCTS P
		ON F.PRODUCT_KEY = P.PRODUCT_KEY
		GROUP BY CATEGORY
	)
SELECT *,
	SUM (TOTAL_SALES) OVER ()AS TOTAL_SALES,
	ROUND(TOTAL_SALES / SUM(TOTAL_SALES) OVER () * 100, 2) || '%' AS PERCENT_OF_TOTAL
FROM CATEGORY_SALES

-------------------------------------------------------------------------------------------------

/*Segment products into cost ranges and
count how many products fall into each segment */
	
WITH COST_SEGMENT AS (SELECT
	PRODUCT_KEY, PRODUCT_NAME, COST,
	CASE
		WHEN COST < 100 THEN 'below 100'
		WHEN COST BETWEEN 100 AND 500  THEN '100-500'
		WHEN COST BETWEEN 500 AND 1000  THEN '500-1000'
		ELSE 'Above 1000'
	END AS COST_RANGE
FROM GOLD.DIM_PRODUCTS)

SELECT COST_RANGE,
	   COUNT(COST_RANGE) AS TOTAL_PRODUCTS
FROM COST_SEGMENT
	GROUP BY COST_RANGE
	ORDER BY TOTAL_PRODUCTS DESC

-------------------------------------------------------------------------------------------------

/*Group customers into three segments based on their spending behavior:
    - VIP: Customers with at least 12 months of history and spending more than €5,000.
    - Regular: Customers with at least 12 months of history but spending €5,000 or less.
    - New: Customers with a lifespan less than 12 months.
And find the total number of customers by each group
*/


WITH SALES_BY_MONTHS AS (
    -- STEP 1: Calculate customer-level metrics
    SELECT
        C.CUSTOMER_KEY, -- Calculate the total amount spent by each customer
        SUM(F.SALES_AMOUNT) AS CUSTOMER_SPENDING, -- Identify the customer's first purchase date
        MIN(F.ORDER_DATE) AS FIRST_ORDER,	-- Identify the customer's most recent purchase date
        MAX(F.ORDER_DATE) AS LAST_ORDER, /* Calculate customer lifespan in total months Convert years into months and add remaining months*/
        (
            EXTRACT( YEAR FROM AGE( MAX(F.ORDER_DATE), MIN(F.ORDER_DATE))) * 12
            +
            EXTRACT( MONTH FROM AGE( MAX(F.ORDER_DATE), MIN(F.ORDER_DATE)))
        ) AS LIFESPAN 
    FROM GOLD.FACT_SALES F  -- Retrieve sales transactions
    LEFT JOIN GOLD.DIM_CUSTOMERS C -- Join customer details using CUSTOMER_KEY
        ON F.CUSTOMER_KEY = C.CUSTOMER_KEY	-- Group transactions customer-wise to calculate individual metrics
    GROUP BY C.CUSTOMER_KEY
)
-- STEP 2: Classify customers into different segments
SELECT
    CUSTOMER_LEVEL,
    COUNT(CUSTOMER_KEY) AS TOTAL_CUSTOMERS  -- Count the number of customers in each segment
FROM (
	SELECT CUSTOMER_KEY,
        CASE  -- Apply business rules to categorize customers
            -- VIP: Lifespan is at least 12 months and total spending is greater than 5000
            WHEN LIFESPAN >= 12 AND CUSTOMER_SPENDING > 5000 THEN 'VIP'
            -- REGULAR: Lifespan is at least 12 months and total spending is 5000 or less
            WHEN LIFESPAN >= 12 AND CUSTOMER_SPENDING <= 5000 THEN 'REGULAR'
            ELSE 'NEW' -- NEW: Customers with lifespan below 12 months
        END AS CUSTOMER_LEVEL -- Retrieve customer-level metrics from the CTE
    FROM SALES_BY_MONTHS
) AS SEGMENTED_CUSTOMERS

-- STEP 3: Group customers according to their segment

GROUP BY CUSTOMER_LEVEL		 

-- STEP 4: Display segments with the highest customer count first

ORDER BY TOTAL_CUSTOMERS DESC; 
-------------------------------------------------------------------------------------------------


