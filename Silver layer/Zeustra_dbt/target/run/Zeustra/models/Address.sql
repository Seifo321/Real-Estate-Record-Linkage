
  
    

  create  table "Zeustra"."public"."address__dbt_tmp"
  
  
    as
  
  (
    

with unique_addresses as(
    SELECT distinct on (md5(concat(address, ', ', city , ', ', d.state , ', ', d.zip_code)))
            md5(concat(address, ', ', city , ', ', d.state , ', ', d.zip_code))::uuid as id,
            address as street_address,
			s.id as state_id,
			c.id as city_id,
			z.id as zip_code_id,
            concat(address, ', ', city , ', ', d.state , ', ', d.zip_code) as full_address,
            standardize_address(
                'us_lex', 'us_gaz', 'us_rules', address,
                concat(city , ', ', d.state , ', ', d.zip_code)
            ) as s
    FROM dbusa d
	INNER JOIN state s
	ON d.state = s.abbreviation

	INNER JOIN city c
	ON s.id = c.state_id
	AND c.name = d.city

	INNER JOIN Zip_code z
	ON c.id = z.city_id
	AND z.zip_code = d.zip_code

	order by md5(concat(address, ', ', city , ', ', d.state , ', ', d.zip_code)), db_usa_last_update desc
)
select   id,
		 street_address,
		 state_id,
		 city_id,
		 zip_code_id,
		 full_address,

		 concat_ws(', ',
				   concat_ws(' ',
					   (s).building, (s).house_num, (s).predir, (s).qual, (s).pretype,
					   (s).name, (s).suftype, (s).sufdir, (s).ruralroute,
					   (s).box, (s).unit, (s).extra
				   ),
				   (s).city,
				   concat_ws(' ', (s).state, (s).postcode)
			   ) as standardize_address

from unique_addresses
  );
  