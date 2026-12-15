
  
    

  create  table "Zeustra"."public"."zip_code_r__dbt_tmp"
  
  
    as
  
  (
    

SELECT DISTINCT
    md5(concat(
        r.record->>'city', ', ',
        r.record->>'zip5'
    ))::uuid AS id,
    r.record->>'zip5' AS zip_code,
    c.id AS city_id,
    s.id AS state_id
FROM "Zeustra"."public"."reonomy" AS r
JOIN "Zeustra"."public"."state_r" AS s
  ON s.abbreviation = r.record->>'state'
JOIN "Zeustra"."public"."city_r" AS c
  ON c.state_id = s.id
 AND c.name = r.record->>'city'
WHERE r.record->>'zip5' IS NOT NULL
  AND r.record->>'city' IS NOT NULL
  AND r.record->>'state' IS NOT NULL
  );
  