
  
    

  create  table "Zeustra"."public"."city_county__dbt_tmp"
  
  
    as
  
  (
    

WITH city_county_pairs AS (
    SELECT DISTINCT
        c.id AS city_id,
        co.id AS county_id
    FROM "Zeustra"."public"."dbusa" AS d
    INNER JOIN "Zeustra"."public"."state" AS s
      ON upper(trim(d.state)) = upper(trim(s.abbreviation))
    INNER JOIN "Zeustra"."public"."city" AS c
      ON c.state_id = s.id
     AND lower(trim(d.city)) = lower(trim(c.name))
    INNER JOIN "Zeustra"."public"."county" AS co
      ON co.state_id = s.id
     AND lower(trim(d.county_description)) = lower(trim(co.name))
    WHERE nullif(trim(d.city), '') IS NOT NULL
      AND nullif(trim(d.state), '') IS NOT NULL
      AND nullif(trim(d.county_description), '') IS NOT NULL
)

SELECT
    md5(concat(city_id::text, '|', county_id::text))::uuid AS id,
    city_id,
    county_id
FROM city_county_pairs
  );
  