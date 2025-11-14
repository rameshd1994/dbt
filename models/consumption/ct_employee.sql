{{ config(materialized="incremental", unique_key="integration_id") }}
 
select
  *,
  emp_id as  integration_id
from {{ source("ebs", "employee") }}