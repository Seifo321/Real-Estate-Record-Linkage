{{
    config(
        materialized='table',
        post_hook="ALTER TABLE {{ this }} ADD PRIMARY KEY (id)"
    )
}}









select distinct on(state_code)
 	   md5(state_code)::uuid as id,
	   state_code as abbreviation,
	   state as name
from {{ref('int_dbusa_address')}}


