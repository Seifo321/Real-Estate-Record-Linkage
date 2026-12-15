

WITH city_county_pairs AS (
    SELECT DISTINCT
        c.id AS city_id,
        co.id AS county_id
    FROM "Zeustra"."public"."dbusa" AS d
    INNER JOIN "Zeustra"."public"."state" AS s
      ON d.state = s.abbreviation
    INNER JOIN "Zeustra"."public"."city" AS c
      ON c.state_id = s.id
     AND d.city = c.name
    INNER JOIN "Zeustra"."public"."county" AS co
      ON co.state_id = s.id
     AND d.county_description =co.name
     AND d.county_description IS NOT NULL
)

SELECT
    md5(concat(city_id::text, '|', county_id::text))::uuid AS id,
    city_id,
    county_id
FROM city_county_pairs