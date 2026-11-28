{{ config(materialized='view') }}
WITH fdic_branches as (
    select 
           INSTITUTION_ID, 
           INSTITUTION_NAME,
           BRANCH_ID, 
           BRANCH_NAME,
           BRANCH_TYPE,
           CITY,
           STATE_CODE   
    from {{ ref('stg_fdic_branches') }}
),

fdic_deposits as (
    select 
           INSTITUTION_ID, 
           BRANCH_ID, 
           REPORTING_DATE,
           VARIABLE_CODE,
           VARIABLE_NAME,
           DEPOSIT_VALUE,
           UNIT  
    from {{ ref('stg_fdic_deposits') }}
)

SELECT 
    b.INSTITUTION_ID,
    b.INSTITUTION_NAME,
    d.BRANCH_ID as deposit_BRANCH_ID,
    b.BRANCH_ID as matched_BRANCH_ID,
    b.BRANCH_NAME,
    b.BRANCH_TYPE,
    b.CITY,
    b.STATE_CODE,
    d.REPORTING_DATE,
    d.VARIABLE_CODE,
    d.VARIABLE_NAME,
    d.DEPOSIT_VALUE,
    d.UNIT
FROM fdic_branches b
FULL OUTER JOIN fdic_deposits d
    ON b.INSTITUTION_ID = d.INSTITUTION_ID
    AND b.BRANCH_ID = d.BRANCH_ID
