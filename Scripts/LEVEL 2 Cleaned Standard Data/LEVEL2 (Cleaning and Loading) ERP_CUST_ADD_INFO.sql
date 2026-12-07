CREATE TABLE level2.erp_cust_add_info (
    cid    VARCHAR(50),
    bdate  DATE,
    gen    VARCHAR(50)
)

INSERT INTO level2.erp_cust_add_info (
	CID, 
	BDATE,
	GEN
)

SELECT
	-- Here we removed un wanted text I,e 'NAS' and tranformed into required column.
	CASE
		WHEN CID LIKE 'NAS%' THEN SUBSTRING(CID, 4, LENGTH(CID))
		ELSE CID
	END AS CST_KEY,
	-- Here we un necesary dates whuich are from future.
	CASE
		when BDATE > now() then  null
		ELSE BDATE 
	END AS BDATE,
	-- Here we tranfomed column into standard  format i,e from shortform to correct form data.
	CASE
		WHEN UPPER(TRIM(GEN)) IN ('M', 'MALE') THEN 'Male'
		WHEN UPPER(TRIM(GEN)) IN ('F', 'FEMALE') THEN 'Female'
		ELSE 'N/A'
	END AS GEN
FROM level1.erp_cust_add_info

	