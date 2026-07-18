{{
  config(
    materialized = 'incremental',
    unique_key='HOST_ID'
    )
}}
select
host_id ,
replace(host_name,' ','_') as host_name,
host_since,
is_superhost,
response_rate,
case
when response_rate >95 then 'VERY GOOD'
WHEN response_rate>80 THEN 'GOOD'
WHEN response_rate>60 THEN 'FAIR'
ELSE 'POOR'
END AS response_rate_quality,
CREATED_AT
 from 
{{ ref('bronze_hosts') }}