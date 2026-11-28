{{ config(materialized='table') }}

WITH agg_bank_deposits AS (
    SELECT *
    FROM {{ ref('agg_bank_deposits') }}
),

bank_growth AS (
    SELECT
        institution_id,
        institution_name,
        reporting_date,
        total_deposits,
        LAG(total_deposits) OVER (
            PARTITION BY institution_id
            ORDER BY reporting_date
        ) AS previous_deposits
    FROM agg_bank_deposits
)

SELECT
    institution_id,
    institution_name,
    reporting_date,
    total_deposits,
    previous_deposits,
    total_deposits - previous_deposits AS deposit_growth,
    ROUND((total_deposits - previous_deposits)
        / NULLIF(previous_deposits, 0) * 100, 2) AS deposit_growth_percentage
FROM bank_growth