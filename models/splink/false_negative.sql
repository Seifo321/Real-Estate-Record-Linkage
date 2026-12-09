{{
    config(
        materialized='table'
    )
}}





select * from {{ source('public', 'match_splink') }}

where
match_probability < 0.75
 and gamma_street =3
 and gamma_zip_code = 1



-- selecting pairs where they share exact street and zip_code but prop < 0.8
