
  
    

  create  table "Zeustra"."public"."stakeholder__dbt_tmp"
  
  
    as
  
  (
    

WITH dbusa_property_links AS (
    SELECT DISTINCT
        c.id AS company_id,
        p.id AS property_id
    FROM "Zeustra"."public"."dbusa" AS d

    JOIN "Zeustra"."public"."company" AS c
      ON lower(trim(d.company_name)) = lower(trim(c.name))

    JOIN "Zeustra"."public"."state" AS s
      ON lower(trim(d.state)) = lower(trim(s.abbreviation))

    JOIN "Zeustra"."public"."city" AS ci
      ON ci.state_id = s.id
     AND lower(trim(d.city)) = lower(trim(ci.name))

    JOIN "Zeustra"."public"."zip_code" AS z
      ON z.city_id = ci.id
     AND trim(d.zip_code) = trim(z.zip_code)

    JOIN "Zeustra"."public"."address" AS a
      ON lower(trim(d.address)) = lower(trim(a.street_address))
     AND a.state_id = s.id
     AND a.city_id = ci.id
     AND a.zip_code_id = z.id

    JOIN "Zeustra"."public"."property" AS p
      ON p.address_id = a.id
)

SELECT
    md5(concat(company_id, ', ', property_id))::uuid AS id,
    property_id,
    company_id,
    'tenant' AS relationship
FROM dbusa_property_links
  );
  