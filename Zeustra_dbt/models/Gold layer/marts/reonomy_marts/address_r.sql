{{
    config(
        materialized='table',
        post_hook=[
            "ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_address_state_id FOREIGN KEY (state_id) REFERENCES {{ ref('state_r') }} (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_address_city_id FOREIGN KEY (city_id) REFERENCES {{ ref('city_r') }} (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_address_zip_code_id FOREIGN KEY (zip_code_id) REFERENCES {{ ref('zip_code_r') }} (id)",
        ]
    )
}}






SELECT
	rd.address_id AS id,
	rd.street_address AS street_address,
	s.id AS state_id,
	c.id AS city_id,
	z.id AS zip_code_id,
	rd.full_address,
	rd.standardize_address
from {{ ref('int_reonomy_address') }} rd
left join {{ ref('state_r') }} s
	on s.abbreviation = rd.state_code
left join {{ ref('city_r') }} c
	on c.name = coalesce(rd.city, upper(trim(rd.raw_city)))
	and c.state_id = s.id
left JOIN {{ ref('zip_code_r') }} AS z
	ON z.city_id = c.id
	AND z.zip_code = coalesce(rd.zip_code, rd.raw_zip_code)