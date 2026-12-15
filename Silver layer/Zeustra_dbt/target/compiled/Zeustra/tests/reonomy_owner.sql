SELECT r.record->>'property_id' as property_id, o.owner->>'name' as owner
FROM reonomy r,
	jsonb_array_elements(r.record->'reported_owners') o(owner)
WHERE o.owner->>'name' IS NULL