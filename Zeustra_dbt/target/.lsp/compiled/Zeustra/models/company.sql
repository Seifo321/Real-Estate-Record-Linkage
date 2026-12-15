


with distinct_companies as (
    select
        distinct on(lower(trim(company_name)))
		lower(trim(company_name))as company_unified_name_format ,
		company_name as name,
        MD5(LOWER(TRIM(company_name)))::uuid as id
    from  "Zeustra"."public"."dbusa"
    order by lower(trim(company_name)), db_usa_last_update desc
)
select id, name from distinct_companies