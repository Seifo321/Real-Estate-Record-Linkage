{{ config(
    materialized='table',
    post_hook=[
        "ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
        "ALTER TABLE {{ this }} ADD CONSTRAINT fk_zip_code_r_city_id FOREIGN KEY (city_id) REFERENCES {{ ref('city_r') }} (id)",
        "ALTER TABLE {{ this }} ADD CONSTRAINT fk_zip_code_r_state_id FOREIGN KEY (state_id) REFERENCES {{ ref('state_r') }} (id)"
    ]
) }}

SELECT DISTINCT
    md5(concat(
        r.record->>'city', ', ',
        r.record->>'zip5'
    ))::uuid AS id,
    r.record->>'zip5' AS zip_code,
    c.id AS city_id,
    s.id AS state_id
FROM {{ source('public', 'reonomy') }} AS r
JOIN {{ ref('state_r') }} AS s
  ON s.abbreviation = r.record->>'state'
JOIN {{ ref('city_r') }} AS c
  ON c.state_id = s.id
 AND c.name = r.record->>'city'
WHERE r.record->>'zip5' IS NOT NULL



--  checking if zip_code belongs to different cities
--   select
-- 	   r.record->>'zip5' ,
-- 	   count(distinct r.record->>'city') city_nums
-- from reonomy r
-- group by 1
-- order by city_nums desc


-- checking whether each pair of zip_code and city appear in different states

--  select 
-- 	   r.record->>'zip5' ,
-- 	   r.record->>'city' city,
-- 	   count(distinct r.record->>'state') n
-- from reonomy r
-- group by 1,2
-- order by n desc
