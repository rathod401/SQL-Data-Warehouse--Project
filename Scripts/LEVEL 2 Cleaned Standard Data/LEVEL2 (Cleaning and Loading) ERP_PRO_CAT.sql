CREATE TABLE level2.erp_pro_cat (
    id           VARCHAR(50),
    cat          VARCHAR(50),
    subcat       VARCHAR(50),
    maintenance  VARCHAR(50)
)

INSERT INTO level2.erp_pro_cat (
            id,
            cat,
            subcat,
            maintenance
        )
SELECT
            id,
            cat,
            subcat,
            maintenance	
        FROM level1.erp_pro_cat;