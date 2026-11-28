{{ config(materialized='view') }}

SELECT
    FDIC_INSTITUTION_ID AS institution_id,
    FDIC_BRANCH_ID AS branch_id,
    INSTITUTION_NAME AS institution_name,
    BRANCH_NAME AS branch_name,
    BRANCH_TYPE AS branch_type,
    ADDRESS AS address,
    CITY AS city,
    GEO_ID_STATE AS state_code,
    GEO_ID_ZIP AS zip_code,
    LATITUDE AS latitude,
    LONGITUDE AS longitude,
    ESTABLISHED_DATE AS established_date,
    MAIN_OFFICE_FLAG AS main_office_flag

FROM {{ source('fdic', 'FDIC_BRANCH_LOCATIONS_INDEX') }}