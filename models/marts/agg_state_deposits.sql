{{config(
    materialized='table')}}
with fct_states as (
    select *
    from {{ ref('fct_branch_deposits') }}
)

SELECT 
   COALESCE(state_code, 'NON_US_STATE') AS state_code,
   reporting_date,
   sum(deposit_value) as total_deposits,
   count(distinct institution_id) as total_institutions,
   count(distinct branch_id) as total_branches
from fct_states
group by 1,2