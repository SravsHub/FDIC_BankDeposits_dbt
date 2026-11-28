{{ config(
    materialized='incremental',
    unique_key=['INSTITUTION_ID', 'BRANCH_ID', 'REPORTING_DATE'],
    incremental_strategy='merge'
) }}

SELECT
    INSTITUTION_ID,
    BRANCH_ID,
    REPORTING_DATE,
    DEPOSIT_VALUE
FROM BANKING_DBT.BANKING_STAGING.STG_FDIC_DEPOSITS_TEST
WHERE VARIABLE_CODE = 'DEPSUMBR'
  AND BRANCH_ID IS NOT NULL

{% if is_incremental() %}
    AND REPORTING_DATE >= DATEADD(
        DAY,
        -{{ var('fdic_lookback_days') }},
        CURRENT_DATE()
    )
{% endif %}