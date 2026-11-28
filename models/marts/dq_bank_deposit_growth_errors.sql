{{ config(materialized='table') }}
WITH Previous_deposits AS (
    SELECT
        *
    FROM {{ ref('agg_bank_deposit_growth') }}
)

SELECT 
 TOTAL_DEPOSITS,
 PREVIOUS_DEPOSITS,
 DEPOSIT_GROWTH,
 DEPOSIT_GROWTH_PERCENTAGE,
'Unexpected growth when previous deposits are NULL' as Validation_error
FROM Previous_deposits
where previous_deposits is null
and (deposit_growth is not null or deposit_growth_percentage is not null)

union all
select  
 TOTAL_DEPOSITS,
 PREVIOUS_DEPOSITS,
 DEPOSIT_GROWTH,
 DEPOSIT_GROWTH_PERCENTAGE,
 'Missing growth calculation' as Validation_error
from Previous_deposits
where previous_deposits is not null     
and (deposit_growth is null or deposit_growth_percentage is null)

union all
select  
 TOTAL_DEPOSITS,
 PREVIOUS_DEPOSITS,
 DEPOSIT_GROWTH,
 DEPOSIT_GROWTH_PERCENTAGE,
 'Inconsistent growth values' as Validation_error
from Previous_deposits
where deposit_growth<>(total_deposits-previous_deposits)

union all
select  
 TOTAL_DEPOSITS,
 PREVIOUS_DEPOSITS,
 DEPOSIT_GROWTH,
 DEPOSIT_GROWTH_PERCENTAGE,
 'Inconsistent growth percentage' as Validation_error
from Previous_deposits
WHERE deposit_growth_percentage<>ROUND((deposit_growth/NULLIF(previous_deposits,0)*100),2)