
  
    

  create  table "Zeustra"."public"."company_tenants_dbusa__dbt_tmp"
  
  
    as
  
  (
    


with distinct_companies as (
    select
        distinct on(lower(trim(company_name)))
		lower(trim(company_name))as company_clean_name ,
		company_name as name,
        MD5(LOWER(TRIM(company_name)))::uuid as id
    from dbusa
    order by lower(trim(company_name)), company_name
)
select id, name from distinct_companies
  );
  