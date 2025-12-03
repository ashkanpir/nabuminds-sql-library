-- QUERY_NAME: auth_failures_120d_by_failure_type_brand
-- THEME: authentication_login
-- PURPOSE: List individual failure records from the last 120 days with failure_type and brand (business_unit_name).
-- PRIMARY_TABLE: nabuminds.site_ods.avos_authentication
-- GRAIN: 1 row per failure event
-- STATUS: draft
-- NOTES: Window is rolling 120 days from CURRENT_TIMESTAMP.

SELECT 
    failure_type,
    user_id,
    business_unit_name,
    ingested_at
FROM `nabuminds.site_ods.avos_authentication`
WHERE 
    authentication_status = 'FAILURE'
    AND ingested_at BETWEEN TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 120 DAY)
                        AND CURRENT_TIMESTAMP()
ORDER BY ingested_at DESC;
