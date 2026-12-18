
  create view "Zeustra"."public"."contacts_company__dbt_tmp"
    
    
  as (
    



SELECT distinct on (r.property_id,lower(co.contact->'company'->>'name'))
       r.property_id,
       'owner'::text AS relationship,
       co.contact->'company'->>'name' as company_name,
       co.contact->'company'->>'dba_name' AS alternative_name,
       (co.contact->'company'->>'sales_volume')::numeric AS sales_volume,
       co.contact->'company'->'urls'->0->>'url' AS website,
       (co.contact->'company'->>'year_founded')::integer AS year_founded,
       r.last_modified_date,
       (co.contact->'company'->>'match_score')::numeric AS true_match_score_confidence

    from "Zeustra"."public"."stg_reonomy" r

    CROSS JOIN LATERAL jsonb_array_elements(contacts) AS co(contact)
    order by r.property_id,lower(co.contact->'company'->>'name') , co.contact->'company'->>'year_founded' is null
  );