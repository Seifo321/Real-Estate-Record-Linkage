{{
    config(
        materialized='table'
    )
}}





select * from {{ source('public', 'match_v1') }}

where
match_probability < 0.75
 and gamma_street =0