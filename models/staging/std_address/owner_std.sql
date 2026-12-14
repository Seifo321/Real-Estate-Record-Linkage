{{
    config(
        materialized='table',
        post_hook=[
            "ALTER TABLE {{ this }} ADD PRIMARY KEY (address_id)"
        ]
    )
}}

WITH src AS (
    SELECT DISTINCT
    addr.address->>'line1' address,
	addr.address->>'city' city,
	addr.address->>'state_code' state,
	addr.address->>'postal_code' zip_code
    FROM {{ source('public', 'reonomy') }} r
    CROSS JOIN LATERAL jsonb_array_elements(r.record->'contacts') AS co(contact)
CROSS JOIN LATERAL jsonb_array_elements(co.contact->'company'->'addresses') AS addr(address)
),

std AS (
    SELECT
        address,
        city,
        state,
        zip_code,
        standardize_address(
            'us_lex', 'us_gaz', 'us_rules',
            address,
            concat(city, ', ', state, ', ', zip_code)
        ) AS s
    FROM src
)

SELECT
    md5(concat(
        address, ', ',
        city, ', ',
        state, ' ',
        zip_code ))::uuid AS address_id,
    address,
    city,
    state,
    zip_code,
    concat_ws(', ',
        concat_ws(' ',
            (s).building, (s).house_num, (s).predir, (s).qual, (s).pretype,
            (s).name, (s).suftype, (s).sufdir, (s).ruralroute,
            (s).box, (s).unit, (s).extra
        ),
        (s).city,
        concat_ws(' ', (s).state, (s).postcode)
    ) AS standardize_address,
    (s).building ,
    (s).house_num,
    (s).predir,
    (s).qual,
    (s).pretype,
    (s).name,
    (s).suftype,
    (s).sufdir,
    (s).ruralroute,
    (s).box,
    (s).unit,
    (s).extra
FROM std