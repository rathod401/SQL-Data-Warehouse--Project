CREATE TABLE level2.crm_prd_info (
    prd_id       INT,
    cat_id       VARCHAR(50),
    prd_key      VARCHAR(50),
    prd_nm       VARCHAR(50),
    prd_cost     INT,
    prd_line     VARCHAR(50),
    prd_start_dt DATE,
    prd_end_dt   DATE
)

INSERT into level2.crm_prd_info(
    prd_id      ,    
    cat_id          ,
    prd_key        ,
    prd_nm          ,
    prd_cost        ,
    prd_line        ,
    prd_start_dt  ,
    prd_end_dt     
  
)
SELECT 
    PRD_ID,
	REPLACE(SUBSTRING(TRIM(PRD_KEY), 1, 5), '-', '_') AS CAT_ID,
	SUBSTRING(TRIM(PRD_KEY), 7, LENGTH(TRIM(PRD_KEY))) AS PRD_KEY1,
	PRD_NM,
	COALESCE(PRD_COST, 0) AS PRD_COST,
	CASE UPPER(TRIM(PRD_LINE))
		WHEN 'M' THEN 'Mountain'
		WHEN 'R' THEN 'Road'
		WHEN 'S' THEN 'Other sales'
		WHEN 'T' THEN 'Touring'
		ELSE 'N\A'
	END AS PRD_LINE,
    CAST(PRD_START_DT AS DATE) AS PRD_START_DT,
	CAST( LEAD(prd_start_dt) OVER ( PARTITION BY PRD_KEY ORDER BY PRD_START_DT ) - INTERVAL '1 day' AS Date ) AS PRD_END_DT 
FROM LEVEL1.CRM_PRD_INFO