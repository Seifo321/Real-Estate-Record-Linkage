{{
    config(
        materialized='table',
        post_hook=[
            "ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_stakeholder_property_id FOREIGN KEY (property_id) REFERENCES {{ ref('property_r') }} (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_stakeholder_owner_id FOREIGN KEY (company_id) REFERENCES {{ ref('company_r') }} (id)",

        ]
    )
}}

WITH stakeholder_tenants_rows AS (
    SELECT
        md5(concat( t.property_id, ', ', comp.id, ', ', 'tenant' ))::uuid AS id,
        comp.id AS company_id,
        t.property_id,
        'tenant'::text AS relationship,
        t.company_name,
        t.alternative_name,
        t.sales_volume,
        t.website,
        t.year_founded,
        t.last_modified_date,
        NULL::numeric AS true_match_score_confidence

    FROM {{ ref('int_tenant') }} t

    JOIN {{ ref('company_r') }} AS comp
      ON comp.name = lower(t.company_name)
),
stakeholder_owners_rows AS (
    SELECT
        md5(concat( cc.property_id, ', ', comp.id, ', ', 'owner' ))::uuid AS id,
        comp.id AS company_id,
        cc.property_id,
        'owner'::text AS relationship,
        cc.company_name,
        cc.alternative_name,
        cc.sales_volume,
        cc.website,
        cc.year_founded,
        cc.last_modified_date,
        cc.true_match_score_confidence

    FROM {{ ref('int_contacts_company') }} cc


    JOIN {{ ref('company_r') }} comp
      ON comp.name = lower(cc.company_name)

)



SELECT

    id,
    property_id,
    company_id,
    relationship,
    company_name,
    alternative_name,
    sales_volume,
    website,
    year_founded,
    last_modified_date,
    true_match_score_confidence

FROM stakeholder_tenants_rows
UNION
SELECT
    id,
    property_id,
    company_id,
    relationship,
    company_name,
    alternative_name,
    sales_volume,
    website,
    year_founded,
    last_modified_date,
    true_match_score_confidence

FROM stakeholder_owners_rows
