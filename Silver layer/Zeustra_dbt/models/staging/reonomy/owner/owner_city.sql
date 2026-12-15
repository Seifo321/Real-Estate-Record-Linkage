{{
    config(
        materialized='table',
        post_hook=[
            "ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_state_id FOREIGN KEY (state_id) REFERENCES {{ ref('state_r') }} (id)"
        ]
    )
}}

select distinct
	   md5(concat(addr.address->>'city', ', ', addr.address->>'state_code'))::uuid as id,
       addr.address->>'city'                   as name,
       s.id                               as state_id
from {{ source('public', 'reonomy') }}  r
CROSS JOIN LATERAL jsonb_array_elements(r.record->'contacts') AS co(contact)
CROSS JOIN LATERAL jsonb_array_elements(co.contact->'company'->'addresses') AS addr(address)
join ({{ ref('state_r') }}) s
  on s.abbreviation = addr.address->>'state_code'
where addr.address->>'city' is not null



