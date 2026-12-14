{{
    config(
        materialized='table',
        post_hook=[
            "ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_address_state_id FOREIGN KEY (state_id) REFERENCES {{ ref('state_r') }} (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_address_city_id FOREIGN KEY (city_id) REFERENCES {{ ref('owner_city') }} (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_address_zip_code_id FOREIGN KEY (zip_code_id) REFERENCES {{ ref('owner_zip_code') }} (id)"
        ]
    )
}}

SELECT
    sd.address_id AS id,
    sd.address AS street_address,
    concat(sd.address, ', ', sd.city, ', ', sd.state, ' ', sd.zip_code) AS full_address,
    s.id AS state_id,
    c.id AS city_id,
    z.id AS zip_code_id,
    sd.building,
    sd.house_num,
    sd.predir,
    sd.qual,
    sd.pretype,
    sd.name,
    sd.suftype,
    sd.sufdir,
    sd.ruralroute,
    sd.box,
    sd.unit,
    sd.extra


FROM {{ ref('owner_std') }} AS sd
LEFT JOIN {{ ref('state_r') }} AS s
  ON s.abbreviation = sd.state
LEFT JOIN {{ ref('owner_city') }} AS c
  ON c.state_id = s.id
 AND c.name = sd.city
LEFT JOIN {{ ref('owner_zip_code') }} AS z
  ON z.city_id = c.id
 AND z.zip_code = sd.zip_code