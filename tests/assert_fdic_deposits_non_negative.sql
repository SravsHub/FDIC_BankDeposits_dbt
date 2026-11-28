WITH intermediate_check AS (

    SELECT
        'INTERMEDIATE' AS MODEL_LAYER,
        INSTITUTION_ID,
        deposit_BRANCH_ID as BRANCH_ID,
        REPORTING_DATE,
        DEPOSIT_VALUE
    FROM {{ ref('int_fdic_branch_deposits') }}
    WHERE DEPOSIT_VALUE < 0

),

mart_check AS (

    SELECT
        'MART' AS MODEL_LAYER,
        INSTITUTION_ID,
        BRANCH_ID,
        REPORTING_DATE,
        DEPOSIT_VALUE
    FROM {{ ref('fct_branch_deposits') }}
    WHERE DEPOSIT_VALUE < 0

)

SELECT * FROM intermediate_check

UNION ALL

SELECT * FROM mart_check