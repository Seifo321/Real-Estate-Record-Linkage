


with unique_addresses as(
    SELECT md5(concat(
        lower(trim(address)), ', ',
        lower(trim(city)) , ', ',
        lower(trim(state)) , ', ',
        lower(trim(zip_code)) ))::uuid as id,
		
        lower(trim(address)) address,
        lower(trim(city)) city,
        lower(trim(state)) state,
        lower(trim(zip_code)) zip_code,
		min(concat(
        trim(address), ', ',
        trim(city) , ', ',
        UPPER(trim(state)) , ' ',
        trim(zip_code))) full_address
    FROM source('public', 'dbusa')
	group by 1,2,3,4,5
)

SELECT id,full_address
from unique_addresses