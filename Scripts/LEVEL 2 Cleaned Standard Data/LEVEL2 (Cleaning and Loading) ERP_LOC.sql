CREATE TABLE level2.erp_loc (
    cid    VARCHAR(50),
    cntry  VARCHAR(50)
)

INSERT INTO level2.erp_loc (
            cid,
            cntry
        )
	SELECT
 	REPLACE(CID, '-', '') AS DDD,
	CASE
		WHEN UPPER(TRIM(CNTRY)) IN ('US', 'USA', 'UNITED STATES') THEN 'United States'
		WHEN UPPER(TRIM(CNTRY)) = 'DE' THEN 'Germany'
		WHEN TRIM(CNTRY) IS NULL
		OR UPPER(TRIM(CNTRY)) = '' THEN 'N/A'
		ELSE TRIM(CNTRY)
	END AS CNTRY
FROM
	level1.erp_loc