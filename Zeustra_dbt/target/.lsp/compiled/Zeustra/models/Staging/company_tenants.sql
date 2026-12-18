


with distinct_companies as (
    select MD5(DISTINCT(LOWER(TRIM(company_name)))) as id, company_name as name
    from "Zeustra"."public"."dbusa"
)
select * from distinct_companies