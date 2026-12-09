{{ config(
    materialized='table',
    post_hook=[
        "ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
        "ALTER TABLE {{ this }} ADD CONSTRAINT fk_zip_code_r_city_id FOREIGN KEY (city_id) REFERENCES {{ ref('owner_city') }} (id)",
        "ALTER TABLE {{ this }} ADD CONSTRAINT fk_zip_code_r_state_id FOREIGN KEY (state_id) REFERENCES {{ ref('state_r') }} (id)"
    ]
) }}



SELECT DISTINCT
    md5(concat_ws('|',
        addr.address->>'city',
        addr.address->>'postal_code',
        addr.address->>'state_code'
    ))::uuid AS id,
    addr.address->>'postal_code' AS zip_code,
    c.id AS city_id,
    s.id AS state_id
FROM reonomy r
CROSS JOIN LATERAL jsonb_array_elements(r.record->'contacts') AS co(contact)
CROSS JOIN LATERAL jsonb_array_elements(co.contact->'company'->'addresses') AS addr(address)
JOIN state_r s
  ON s.abbreviation = addr.address->>'state_code'
JOIN owner_city AS c
  ON c.state_id = s.id
 AND c.name = addr.address->>'city'
WHERE addr.address->>'postal_code' IS NOT NULL




--  checking if zip_code belongs to different cities
-- SELECT
-- 	addr.address->>'postal_code' zip_code,
-- 	count ( distinct addr.address->>'city') as n
	
-- FROM reonomy AS r
-- CROSS JOIN LATERAL jsonb_array_elements(r.record->'contacts') AS co(contact)
-- CROSS JOIN LATERAL jsonb_array_elements(co.contact->'company'->'addresses') AS addr(address)
-- group by 1
-- order by n desc



-- checking whether each pair of zip_code and city appear in different states

--  select 
-- 	   r.record->>'zip5' ,
-- 	   r.record->>'city' city,
-- 	   count(distinct r.record->>'state') n
-- from reonomy r
-- group by 1,2
-- order by n desc
