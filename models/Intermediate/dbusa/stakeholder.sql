{{
	 config(
	materialized='table',
	post_hook=["ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
	"ALTER TABLE {{ this }} ADD CONSTRAINT fk_property_id FOREIGN KEY (property_id) REFERENCES {{ ref('property') }} (id)",
	"ALTER TABLE {{ this }} ADD CONSTRAINT fk_company_id FOREIGN KEY (company_id) REFERENCES {{ ref('company') }} (id)"]
  )
}}

WITH stakeholder_rows AS (
    SELECT
        c.id AS company_id,
        p.id AS property_id,
        concat(
            d.street_address, ', ', d.city, ', ', d.state_code, ' ', d.zip_code
        ) AS full_address,

        d.alternative_name,
        d.sales,
        d.sales_volume,
        d.sales_volume_description,
        d.website,
        d.year_founded,
        d.last_modified_at

    FROM {{ ref('stg_dbusa_tenants') }} AS d
    JOIN {{ ref('company') }} AS c
      ON c.name = d.company_name_clean
    JOIN {{ref('property')}} AS p
      ON p.id = md5(concat(d.street_address, ', ', d.city, ', ', d.state_code, ' ', d.zip_code))::uuid

)
SELECT DISTINCT on (property_id, company_id)
	md5(concat(
	    property_id, ', ',
	    company_id
	))::uuid AS id,

    property_id,
    company_id,
    'tenant' AS relationship,
    full_address,
    alternative_name,
    sales,
    sales_volume,
    sales_volume_description,
    website,
    year_founded,
    last_modified_at

FROM stakeholder_rows
order by property_id, company_id, last_modified_at desc