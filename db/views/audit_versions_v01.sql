SELECT versions.id,  
       versions.item_type,
       versions.item_id, 
       versions.event, 
       versions.object, 
       versions.created_at, 
       versions.object_changes, 
       users.id as user_id,
       users.first_name,
       users.last_name,
       users.email
  FROM versions
        LEFT JOIN users ON cast(versions.whodunnit AS INTEGER) = users.id