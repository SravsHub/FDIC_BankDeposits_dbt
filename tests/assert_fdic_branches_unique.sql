SELECT
    institution_id,
    branch_id,
    COUNT(*) AS record_count

FROM {{ ref('stg_fdic_branches') }}

GROUP BY
    institution_id,
    branch_id

HAVING COUNT(*) > 1