SELECT
  failure_type,
  COUNT(*) AS c
FROM `nabuminds.site_ods.avos_authentication`
WHERE business_unit_name='REXBET.COM'
  AND authentication_status='FAILURE'
GROUP BY failure_type;
