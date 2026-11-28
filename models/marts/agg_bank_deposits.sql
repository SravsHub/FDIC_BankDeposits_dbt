{{ config(materialized='table') }}
with fct_deposits as (
    select *
    from {{ ref('fct_branch_deposits') }}
)

select 
   institution_id,
   institution_name,
   reporting_date,
   sum(deposit_value) as total_deposits,
   count(distinct branch_id) as total_branches,
   avg(deposit_value) as avg_deposit_per_branch
from fct_deposits
group by institution_id, institution_name, reporting_date   