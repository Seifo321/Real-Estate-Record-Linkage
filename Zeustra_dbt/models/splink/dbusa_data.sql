{{
    config(
        materialized='table',
        post_hook= "ALTER TABLE {{ this }} ADD PRIMARY KEY (property_id)"
    )
}}


SELECT
    id::TEXT as property_id,
    full_address,
    house_num,
    street,
    city,
    state,
    zip_code,
    longitude,
    latitude
from property