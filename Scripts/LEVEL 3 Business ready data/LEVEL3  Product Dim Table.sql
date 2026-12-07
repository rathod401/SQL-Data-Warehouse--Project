CREATE SCHEMA IF NOT EXISTS level3;

CREATE TABLE level3.dim_products (
    product_key         BIGINT,
    product_id          INT,
    product_number      VARCHAR(50),
    product_name        VARCHAR(100),
    catergory_id        VARCHAR(50),
    catergory           VARCHAR(100),
    sub_catergory       VARCHAR(100),
    product_line        VARCHAR(50),
    product_cost        INT,
    product_star_dt     TIMESTAMP,
    maintenance         VARCHAR(50)
)


INSERT INTO level3.dim_products (
    product_key,
    product_id,
    product_number,
    product_name,
    catergory_id,
    catergory,
    sub_catergory,
    product_line,
    product_cost,
    product_star_dt,
    maintenance
)

SELECT
	ROW_NUMBER() OVER ( ORDER BY PN.PRD_START_DT, PN.PRD_KEY ) AS PRODUCT_KEY,
	PN.PRD_ID AS PRODUCT_ID,
	PN.PRD_KEY AS PRODUCT_NUMBER,
	PN.PRD_NM AS PRODUCT_NAME,
	PN.CAT_ID AS CATERGORY_ID,
	PC.CAT AS CATERGORY,
	PC.SUBCAT AS SUB_CATERGORY,
	PN.PRD_LINE AS PRODUCT_LINE,
	PN.PRD_COST AS PRODUCT_COST,
	PN.PRD_START_DT AS PRODUCT_STAR_DT,
	PC.MAINTENANCE AS MAINTENANCE
FROM level2.crm_prd_info AS PN
	 LEFT JOIN level2.ERP_PRO_CAT PC
	 ON PN.CAT_ID = PC.ID
WHERE PN.PRD_END_DT IS NULL