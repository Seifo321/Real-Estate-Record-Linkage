{{
    config(
        materialized='table',
        post_hook=[
            "ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_stakeholder_property_id FOREIGN KEY (property_id) REFERENCES {{ ref('property_r') }} (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_stakeholder_owner_id FOREIGN KEY (owner_id) REFERENCES {{ ref('owner') }} (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_stakeholder_tenant_id FOREIGN KEY (tenant_id) REFERENCES {{ ref('tenant') }} (id)"

        ]
    )
}}

WITH stakeholder_tenants_rows AS (
    SELECT
        NULL::uuid AS owner_id,
        tn.id::uuid AS tenant_id,
        (p.id::uuid) AS property_id,
        'tenant'::text AS relationship,
        p.full_address AS full_address,

        t.tenant->>'tradestyle_name' AS alternative_name,
        NULL::text AS sales,
        (t.tenant->>'sales_volume')::numeric AS sales_volume,
        NULL::text AS sales_volume_description,
        t.tenant->>'website' AS website,
        (t.tenant->>'year_started')::integer AS year_founded,
        (r.record->>'master_update_time')::timestamp AS last_modified_date,
        NULL::numeric AS true_match_score_confidence

    FROM {{ source('public', 'reonomy') }} AS r
    CROSS JOIN LATERAL jsonb_array_elements(r.record->'tenants') AS t(tenant)

    JOIN {{ ref('tenant') }} AS tn
      ON tn.name = lower(t.tenant->>'business_name')

    JOIN {{ ref('property_r') }} AS p
      ON p.id = (r.record->>'property_id')::UUID

    WHERE t.tenant->>'business_name' IS NOT NULL
),
stakeholder_owners_rows AS (
    SELECT
        o.id::uuid AS owner_id,
        NULL::uuid AS tenant_id,
        (p.id::uuid) AS property_id,
        'owner'::text AS relationship,
        p.full_address AS full_address,

        co.contact->'company'->>'dba_name' AS alternative_name,
        NULL::text AS sales,
        (co.contact->'company'->>'sales_volume')::numeric AS sales_volume,
        NULL::text AS sales_volume_description,
        co.contact->'company'->'urls'->0->>'url' AS website,
        (co.contact->'company'->>'year_founded')::integer AS year_founded,
        (r.record->>'master_update_time')::timestamp AS last_modified_date,
        (co.contact->'company'->>'match_score')::numeric AS true_match_score_confidence

    FROM  {{ source('public', 'reonomy') }} r
    CROSS JOIN LATERAL jsonb_array_elements(r.record->'contacts') AS co(contact)

    JOIN {{ ref('owner') }} o
      ON o.name = lower(co.contact->'company'->>'name')

    JOIN {{ ref('property_r') }} p
      ON p.id = (r.record->>'property_id')::UUID

    WHERE co.contact->'company'->>'name' IS NOT NULL
)



SELECT
    md5(concat(
        property_id, ', ',
        owner_id, ', ',
        tenant_id, ', ',
        relationship, ', ',
        full_address, ', ',
        alternative_name, ', ',
        sales, ', ',
        sales_volume, ', ',
        sales_volume_description, ', ',
        website, ', ',
        year_founded, ', ',
        last_modified_date,
        true_match_score_confidence
    ))::uuid AS id,

    property_id,
    owner_id,
    tenant_id,
    relationship,
    full_address,
    alternative_name,
    sales,
    sales_volume,
    sales_volume_description,
    website,
    year_founded,
    last_modified_date,
    true_match_score_confidence

FROM stakeholder_tenants_rows
UNION
SELECT
    md5(concat(
        property_id, ', ',
        owner_id, ', ',
        tenant_id, ', ',
        relationship, ', ',
        full_address, ', ',
        alternative_name, ', ',
        sales, ', ',
        sales_volume, ', ',
        sales_volume_description, ', ',
        website, ', ',
        year_founded, ', ',
        last_modified_date,
        true_match_score_confidence
    ))::uuid AS id,

    property_id,
    owner_id,
    tenant_id,
    relationship,
    full_address,
    alternative_name,
    sales,
    sales_volume,
    sales_volume_description,
    website,
    year_founded,
    last_modified_date,
    true_match_score_confidence

FROM stakeholder_owners_rows
