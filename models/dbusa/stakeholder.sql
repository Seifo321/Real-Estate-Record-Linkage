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
            d.address, ', ', d.city, ', ', d.state, ' ', d.zip_code
        ) AS full_address,

        d.company_name_2 AS alternative_name,
        d.sales,
        d.sales_volume::numeric AS sales_volume,
        d.sales_volume_description,
        d.url AS website,
        NULLIF(d.year_established, 'N/A')::integer AS year_founded,
        d.db_usa_last_update::timestamp AS last_modified_date

    FROM {{ source('public', 'dbusa') }} AS d
    JOIN {{ ref('company') }} AS c
      ON c.name = lower(d.company_name)
    JOIN {{ref('property')}} AS p
      ON p.id = md5(concat(
          d.address, ', ', d.city, ', ', d.state, ' ', d.zip_code, ', ',
          d.longitude, ', ', d.latitude
      ))::uuid
)
SELECT DISTINCT
	md5(concat(
	    property_id, ', ',
	    company_id, ', ',
	    full_address, ', ',
	    alternative_name, ', ',
	    sales, ', ',
	    sales_volume, ', ',
	    sales_volume_description, ', ',
	    website, ', ',
	    year_founded, ', ',
	    last_modified_date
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
    last_modified_date

FROM stakeholder_rows