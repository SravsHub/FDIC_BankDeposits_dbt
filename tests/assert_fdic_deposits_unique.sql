SELECT
    institution_id,
    branch_id,
    variable_code,
    reporting_date,
    COUNT(*) AS record_count

FROM {{ ref('stg_fdic_deposits') }}

GROUP BY
    institution_id,
    branch_id,
    variable_code,
    reporting_date

HAVING COUNT(*) > 1