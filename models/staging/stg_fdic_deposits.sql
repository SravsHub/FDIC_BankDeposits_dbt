
{{ config(
    materialized='view'
) }}

SELECT
    FDIC_INSTITUTION_ID AS institution_id,
    FDIC_BRANCH_ID AS branch_id,
    VARIABLE AS variable_code,
    VARIABLE_NAME AS variable_name,
    DATE AS reporting_date,
    VALUE AS deposit_value,
    UNIT AS unit,

    CURRENT_TIMESTAMP() AS dbt_loaded_at

FROM {{ source(
    'fdic',
    'FDIC_SUMMARY_OF_DEPOSITS_TIMESERIES'
) }}
