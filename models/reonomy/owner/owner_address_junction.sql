{{
    config(
        materialized='table',
        post_hook=[
            "ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_owner_address_junction_owner_id FOREIGN KEY (owner_id) REFERENCES {{ ref('owner') }} (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_owner_address_junction_address_id FOREIGN KEY (owner_address_id) REFERENCES {{ ref('owner_address') }} (id)"
        ]
    )
}}

SELECT DISTINCT
    md5(concat(o.id, ', ', oa.id))::uuid AS id,
    o.id AS owner_id,
    oa.id AS owner_address_id
FROM {{ source('public', 'reonomy') }} AS r
CROSS JOIN LATERAL jsonb_array_elements(r.record->'contacts') AS co(contact)
CROSS JOIN LATERAL jsonb_array_elements(
    co.contact->'company'->'addresses'
) AS addr(address)
JOIN {{ ref('owner_address') }} AS oa
  ON oa.id = md5(concat(
      addr.address->>'line1', ', ',
      addr.address->>'city', ', ',
      addr.address->>'state_code', ' ',
      addr.address->>'postal_code'
  ))::uuid
JOIN {{ ref('owner') }} AS o
  ON o.id = md5(lower(co.contact->'company'->>'name'))::uuid
WHERE co.contact->'company'->>'name' IS NOT NULL
