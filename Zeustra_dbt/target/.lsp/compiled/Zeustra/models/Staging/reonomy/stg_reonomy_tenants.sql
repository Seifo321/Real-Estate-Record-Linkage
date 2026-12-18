

WITH tenants_data AS(
	SELECT
        r.record->'property_id' AS property_id,
        tenant
	FROM "Zeustra"."public"."reonomy" AS r,
		jsonb_array_elements(record->'tenants') AS t(tenant)
)

SELECT
    md5(tenant->>'id') AS id,
    tenant->>'business_name' AS name,
    tenant->>'tradestyle_name' AS alternative_name,
    property_id AS original_data_source_property_id,
    tenant->>'dbus' AS data_source_company_id,
    tenant->>'city' AS city,
    tenant->>'state' AS state,
    tenant->>'zip_code' AS zip_code,
    tenant->>'address' AS address,
    tenant->>'name' AS name,
    tenant->>'url' AS website
from tenants_data
LIMIT 10