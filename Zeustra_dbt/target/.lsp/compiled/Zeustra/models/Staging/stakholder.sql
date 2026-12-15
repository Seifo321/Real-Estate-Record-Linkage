


with stakeholder_cte as(
    select distinct on(MD5(CONCAT(c.id, '-', property_id)))MD5(CONCAT(c.id, '-', property_id))::uuid as id 
		,property_id
		,c.id as company_id,
		'tenant' as relationship
from source('public', 'dbusa') d inner join refcompany_tenants_dbusa c on lower(trim(d.company_name)) = lower(trim(c.name))
order by MD5(CONCAT(c.id, '-', property_id)), company_id
)
select * from stakeholder_cte