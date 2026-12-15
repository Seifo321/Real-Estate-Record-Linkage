{{config(materialized='table', post_hook = 'ALTER TABLE {{ this }} ADD PRIMARY KEY (id)')}}



select
        distinct
		md5(company_name_clean)::uuid as id,
		company_name_clean as name

from  {{ref('stg_dbusa_tenants')}}
























-- counting company name in lowercase and see if they are equal the original name count
-- select count(distinct lower (company_name)),count(distinct company_name)
-- from dbusa
--  there are company names that are different from the original name for the same company
--
-- select lower(company_name),count(distinct company_name) n
-- from dbusa
-- group by 1
-- order by n desc