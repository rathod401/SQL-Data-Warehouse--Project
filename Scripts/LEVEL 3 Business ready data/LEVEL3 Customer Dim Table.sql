CREATE TABLE level3.dim_customers (
    customer_key       BIGINT,
    customer_id        INT,
    customer_number    VARCHAR(50),
    first_name         VARCHAR(50),
    last_name          VARCHAR(50),
    country            VARCHAR(50),
    marital_status     VARCHAR(50),
    gender             VARCHAR(50),
    create_date        DATE,
    birth_date         DATE
);

INSERT INTO level3.dim_customers (
    customer_key,
    customer_id,
    customer_number,
    first_name,
    last_name,
    country,
    marital_status,
    gender,
    create_date,
    birth_date
)


SELECT
	ROW_NUMBER() OVER (ORDER BY CI.CST_ID ) as Customer_Key,
	CI.CST_ID as Customer_ID,
	CI.CST_KEY as Customer_number,
	CI.CST_FIRSTNAME as First_name,
	CI.CST_LASTNAME as last_name,
	LA.CNTRY as Country, 
	CI.CST_MARITAL_STATUS as MARITAL_STATUS,
	CASE
		WHEN CI.CST_GNDR != 'n/a' THEN CI.CST_GNDR
		ELSE COALESCE(CA.GEN, 'n/a')
	END AS GENDER,
	CI.CST_CREATE_DATE as CREATE_DATE,
	BDATE as Birth_date
FROM SILVER.CRM_CUST_INFO AS CI
LEFT JOIN level2.crm_cust_info AS CA
ON CI.CST_KEY = CA.CID
LEFT JOIN level2.erp_loc AS LA
ON CI.CST_KEY = LA.CID