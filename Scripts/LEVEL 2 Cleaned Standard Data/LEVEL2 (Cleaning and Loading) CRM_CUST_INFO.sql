CREATE TABLE level2.crm_cust_info (
    cst_id              INT,
    cst_key             VARCHAR(50),
    cst_firstname       VARCHAR(50),
    cst_lastname        VARCHAR(50),
    cst_marital_status  VARCHAR(50),
    cst_gndr            VARCHAR(50),
    cst_create_date     DATE
);

INSERT INTO level2.crm_cust_info (
    cst_id,
    cst_key,
    cst_firstname,
    cst_lastname,
    cst_marital_status,
    cst_gndr,
    cst_create_date
)

SELECT
    cst_id,
    cst_key,

    -- Remove leading and trailing spaces
    TRIM(cst_firstname) AS cst_firstname,
    TRIM(cst_lastname) AS cst_lastname,

    -- Standardize marital status
    CASE
        WHEN UPPER(TRIM(cst_marital_status)) = 'M'
            THEN 'Married'
        WHEN UPPER(TRIM(cst_marital_status)) = 'S'
            THEN 'Single'
        ELSE 'N/A'
    END AS cst_marital_status,

    -- Standardize gender values
    CASE
        WHEN UPPER(TRIM(cst_gndr)) IN ('M', 'MALE')
            THEN 'Male'
        WHEN UPPER(TRIM(cst_gndr)) IN ('F', 'FEMALE')
            THEN 'Female'
        ELSE 'N/A'
    END AS cst_gndr,

    cst_create_date

FROM (
    -- Identify the latest record for each customer
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY cst_id
            ORDER BY cst_create_date DESC
        ) AS flag_last

    FROM level1.crm_cust_info

    WHERE cst_id IS NOT NULL

) AS t

-- Keep only the latest record per customer
WHERE flag_last = 1;
