{{ config(
    materialized='incremental',
    unique_key=['INSTITUTION_ID', 'BRANCH_ID', 'REPORTING_DATE'],
    incremental_strategy='merge'
) }}

WITH fct_deposits AS (

    SELECT *
    FROM {{ ref('int_fdic_branch_deposits') }}

)

SELECT
    INSTITUTION_ID,
    INSTITUTION_NAME,
    DEPOSIT_BRANCH_ID AS BRANCH_ID,
    BRANCH_NAME,
    CITY,
    STATE_CODE,
    REPORTING_DATE,
    YEAR(REPORTING_DATE) AS REPORTING_YEAR,
    QUARTER(REPORTING_DATE) AS REPORTING_QUARTER,
    DEPOSIT_VALUE,
    UNIT

FROM fct_deposits

WHERE VARIABLE_CODE = 'DEPSUMBR'
  AND DEPOSIT_BRANCH_ID IS NOT NULL

{% if is_incremental() %}

  AND REPORTING_DATE >= DATEADD(
      DAY,
      -{{ var('fdic_lookback_days') }},
      CURRENT_DATE()
  )

{% endif %}