
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  SELECT r.record->>'property_id' as property_id, o.owner->>'name' as owner
FROM reonomy r,
	jsonb_array_elements(r.record->'reported_owners') o(owner)
WHERE o.owner->>'name' IS NULL
  
  
      
    ) dbt_internal_test