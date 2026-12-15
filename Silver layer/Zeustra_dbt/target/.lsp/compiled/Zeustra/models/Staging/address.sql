


with unique_addresses as(
    SELECT distinct on (md5(concat(address, ', ', city , ', ', state , ', ', zip_code)))
            md5(concat(address, ', ', city , ', ', state , ', ', zip_code))::uuid as id,
            address as street_address,
            concat(address, ', ', city , ', ', state , ', ', zip_code) as full_address,
            standardize_address(
                'us_lex', 'us_gaz', 'us_rules',
                concat(address, ', ', city , ', ', state , ', ', zip_code)
            ) as s
    FROM source('public', 'dbusa')
	order by md5(concat(address, ', ', city , ', ', state , ', ', zip_code)), db_usa_last_update desc
),

standardized as (
    select id
    ,street_address,
     full_address,
    concat(
            (s).building, ' ', (s).house_num, ' ', (s).predir, ' ', (s).qual, ' ', (s).pretype, ' ',
            (s).name, ' ', (s).suftype, ' ', (s).sufdir, ' ', (s).ruralroute,
            (s).box, ' ', (s).unit, ' ', (s).extra, ', ', (s).city, ', ', (s).state, ', ', (s).zip
    ) as standardized_address
    from unique_addresses
)




SELECT id,full_address
from standardized