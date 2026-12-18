

SELECT
    rd.address_id AS id,
    rd.address AS street_address,
    s.id AS state_id,
    c.id AS city_id,
    z.id AS zip_code_id,
    concat(rd.address, ', ', rd.city, ', ', rd.state, ' ', rd.zip_code) AS full_address,
    rd.standardize_address,
    rd.latitude,
    rd.longitude
FROM "Zeustra"."public"."int_reonomy_address" AS rd
LEFT JOIN "Zeustra"."public"."state_r" AS s
  ON s.abbreviation = rd.state
LEFT JOIN "Zeustra"."public"."city_r" AS c
  ON c.state_id = s.id
 AND c.name = sd.city
LEFT JOIN "Zeustra"."public"."zip_code_r" AS z
  ON z.city_id = c.id
 AND z.zip_code = rd.zip_code