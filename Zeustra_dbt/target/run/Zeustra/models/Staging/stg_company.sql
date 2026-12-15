
  
    

  create  table "Zeustra"."public"."stg_company__dbt_tmp"
  
  
    as
  
  (
    

WITH dbusa_rows AS (
    SELECT
        *,
        standardize_address(
            'us_lex',
            'us_gaz',
            'us_rules',
            CONCAT(address, ', ', city, ', ', state, ' ', zip_code)
        ) AS std
    FROM "Zeustra"."public"."dbusa" AS dbusa
)

SELECT
    md5(dbusa_id) AS id,
    company_name AS name,
    company_name_2 AS alternative_name,
    property_id AS original_data_source_property_id,
    dbusa_id AS data_source_company_id,
    address,
    CONCAT(address, ', ', city, ', ', state, ' ', zip_code) AS full_address,
    (std).house_num AS house_num,
    (std).name AS street_name,
    address AS street_address,
    (std).predir AS predir,
    (std).sufdir AS sufdir,
    (std).suftype AS suftype,
    (std).unit AS unit,
    (std).building AS building,
    (std).box AS box,
    city,
    state,
    zip_code,
    'USA' AS country,
    url AS website,
    sales_volume::NUMERIC AS annual_revenue,
    NULLIF(year_established,'N/A')::INT AS year_founded,
    db_usa_last_update::Timestamp AS last_modified_date,
    NULL::INT AS number_of_liked_properties,
    NULL::INT AS parent_company_id,
    NULL::NUMERIC AS true_match_confidence_score
FROM dbusa_rows
  );
  