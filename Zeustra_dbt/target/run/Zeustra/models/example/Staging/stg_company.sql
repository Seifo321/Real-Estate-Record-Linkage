
  
    

  create  table "Zeustra"."public"."stg_company__dbt_tmp"
  
  
    as
  
  (
    



SELECT
    -- ID as MD5 hash
    MD5(CONCAT(
        LOWER(TRIM(company_name)), LOWER(TRIM(address)), LOWER(TRIM(city)), LOWER(TRIM(state)),
        COALESCE(LOWER(TRIM(zip_code)), '') )) AS id,

    company_name   AS name,
    company_name_2 AS alternative_name,
    property_id    AS original_data_source_property_id,
    dbusa_id       AS data_source_company_id,
    address,
    city,
    state,
    zip_code,
    'USA'          AS country,
    url            AS website,

    CONCAT(address, ', ', city, ', ', state, ' ', COALESCE(zip_code, '')) AS full_address,
    (std).house_num          AS house_num,
    (std).name               AS street_name,
    address                  AS street_address,
    (std).predir             AS predir,
    (std).sufdir             AS sufdir,
    (std).suftype            AS suftype,
    (std).unit               AS unit,
    (std).building           AS building,
    
    NULLIF(sales_volume, '')::NUMERIC       AS annual_revenue,

    NULLIF(year_established, '')::INT       AS year_founded,
    
    db_usa_last_update::TIMESTAMP           AS last_modified_date,

    -- NULL placeholders for reonomy columns (added later)
    NULL::INT                                           AS number_of_liked_properties,
    NULL::INT                                           AS parent_company_id,
    NULL::NUMERIC                                       AS true_match_confidence_score

FROM (
    SELECT
        *,
        standardize_address(
            'us_lex',
            'us_gaz',
            'us_rules',
            CONCAT(address, ', ', city, ', ', state, ' ', COALESCE(zip_code, ''))
        ) AS std
    FROM dbusa
) sub
  );
  