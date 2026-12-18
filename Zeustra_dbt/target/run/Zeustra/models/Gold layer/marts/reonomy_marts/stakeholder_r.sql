
  
    

  create  table "Zeustra"."public"."stakeholder_r__dbt_tmp"
  
  
    as
  
  (
    

WITH stakeholder_tenants_rows AS (
    SELECT
        md5(concat( t.property_id, ', ', comp.id, ', ', 'tenant' ))::uuid AS id,
        comp.id AS company_id,
        t.property_id,
        'tenant'::text AS relationship,
        t.company_name,
        t.alternative_name,
        t.sales_volume,
        t.website,
        t.year_founded,
        t.last_modified_date,
        NULL::numeric AS true_match_score_confidence

    FROM "Zeustra"."public"."tenant" t

    JOIN "Zeustra"."public"."company_r" AS comp
      ON comp.name = lower(t.company_name)
),
stakeholder_owners_rows AS (
    SELECT
        md5(concat( cc.property_id, ', ', comp.id, ', ', 'owner' ))::uuid AS id,
        comp.id AS company_id,
        cc.property_id,
        'owner'::text AS relationship,
        cc.company_name,
        cc.alternative_name,
        cc.sales_volume,
        cc.website,
        cc.year_founded,
        cc.last_modified_date,
        cc.true_match_score_confidence

    FROM "Zeustra"."public"."contacts_company" cc


    JOIN "Zeustra"."public"."company_r" comp
      ON comp.name = lower(cc.company_name)

)



SELECT

    id,
    property_id,
    company_id,
    relationship,
    company_name,
    alternative_name,
    sales_volume,
    website,
    year_founded,
    last_modified_date,
    true_match_score_confidence

FROM stakeholder_tenants_rows
UNION
SELECT
    id,
    property_id,
    company_id,
    relationship,
    company_name,
    alternative_name,
    sales_volume,
    website,
    year_founded,
    last_modified_date,
    true_match_score_confidence

FROM stakeholder_owners_rows
  );
  