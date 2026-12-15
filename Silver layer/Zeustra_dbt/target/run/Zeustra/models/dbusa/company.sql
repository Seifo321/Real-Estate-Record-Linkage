
  
    

  create  table "Zeustra"."public"."company__dbt_tmp"
  
  
    as
  
  (
    



select
        distinct
		md5(lower(company_name))::uuid as id,
		lower(company_name) as name

from  "Zeustra"."public"."dbusa"




-- counting comapny name in lowercase and see if they are equeal the original name count
-- select count(distinct lower (company_name)),count(distinct company_name)
-- from dbusa
--  there are company names that are different from the original name for the same company
--
-- select lower(company_name),count(distinct company_name) n
-- from dbusa
-- group by 1
-- order by n desc
  );
  