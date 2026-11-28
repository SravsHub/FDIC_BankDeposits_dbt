SELECT *
FROM {{ref('int_fdic_branch_deposits')}}
WHERE  matched_BRANCH_ID IS NULL