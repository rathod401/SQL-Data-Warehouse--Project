CREATE VIEW Level3.Fact_sales as 
	SELECT
		SD.SLS_ORD_NUM as Sales_Order,
		GP.PRODUCT_KEY ,
		GC.CUSTOMER_KEY,
		SD.SLS_ORDER_DT as Order_date,
		SD.SLS_SHIP_DT as Shipping_date,
		SD.SLS_DUE_DT as Due_date,
		SD.SLS_SALES as Sales_amount,
		SD.SLS_QUANTITY as Quantity,
		SD.SLS_PRICE as Price
	FROM level2.crm_sales_details SD
		LEFT JOIN GOLD.DIM_PRODUCTS GP
		ON SD.SLS_PRD_KEY = GP.PRODUCT_NUMBER
		LEFT JOIN GOLD.DIM_CUSTOMERS GC
		ON SD.SLS_CUST_ID = GC.CUSTOMER_ID