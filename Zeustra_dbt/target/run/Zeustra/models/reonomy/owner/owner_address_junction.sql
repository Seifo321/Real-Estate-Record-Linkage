
  
    

  create  table "Zeustra"."public"."owner_address_junction__dbt_tmp"
  
  
    as
  
  (
    

SELECT DISTINCT
    md5(concat(o.id, ', ', oa.id))::uuid AS id,
    o.id AS owner_id,
    oa.id AS owner_address_id
FROM "Zeustra"."public"."reonomy" AS r
CROSS JOIN LATERAL jsonb_array_elements(r.record->'contacts') AS co(contact)
CROSS JOIN LATERAL jsonb_array_elements(
    co.contact->'company'->'addresses'
) AS addr(address)
JOIN "Zeustra"."public"."owner_address" AS oa
  ON oa.id = md5(concat(
      addr.address->>'line1', ', ',
      addr.address->>'city', ', ',
      addr.address->>'state_code', ' ',
      addr.address->>'postal_code'
  ))::uuid
JOIN "Zeustra"."public"."owner" AS o
  ON o.id = md5(lower(co.contact->'company'->>'name'))::uuid
WHERE co.contact->'company'->>'name' IS NOT NULL
  );
  