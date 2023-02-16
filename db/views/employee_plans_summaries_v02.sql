SELECT plans.driver_id AS employee_id, 
       plans.id AS plan_id, 
       plans.name AS plan_name,
       locations.name AS location_name,
       plans.start_date,
       EXTRACT(ISODOW FROM plans.start_date) AS day_of_week,
       frequency_types.description AS frequency,
        'Driver' AS role_type
  FROM plans 
       INNER JOIN frequency_types 
                  ON plans.frequency_type_id = frequency_types.id
       INNER JOIN locations 
                  ON plans.location_id = locations.id                  
 WHERE plans.active = true AND 
       plans.driver_id IS NOT NULL
UNION
SELECT plans.helper_a_id AS employee_id, 
       plans.id AS plan_id, 
       plans.name AS plan_name,
       locations.name AS location_name,       
       plans.start_date,
       EXTRACT(ISODOW FROM plans.start_date) AS day_of_week,       
       frequency_types.description AS frequency,
        'Helper' AS role_type
  FROM plans 
       INNER JOIN frequency_types 
                  ON plans.frequency_type_id = frequency_types.id
       INNER JOIN locations 
                  ON plans.location_id = locations.id                         
 WHERE plans.active = true AND 
       plans.helper_a_id IS NOT NULL
UNION
SELECT plans.helper_b_id AS employee_id, 
       plans.id AS plan_id, 
       plans.name AS plan_name,
       locations.name AS location_name,       
       plans.start_date,
       EXTRACT(ISODOW FROM plans.start_date) AS day_of_week,       
       frequency_types.description AS frequency,
        'Helper' AS role_type
  FROM plans 
       INNER JOIN frequency_types 
                  ON plans.frequency_type_id = frequency_types.id
       INNER JOIN locations 
                  ON plans.location_id = locations.id                         
 WHERE plans.active = true AND 
       plans.helper_b_id IS NOT NULL      
UNION
SELECT plans.helper_c_id AS employee_id, 
       plans.id AS plan_id, 
       plans.name AS plan_name,
       locations.name AS location_name,
       plans.start_date,
       EXTRACT(ISODOW FROM plans.start_date) AS day_of_week,
       frequency_types.description AS frequency,
        'Helper' AS role_type
  FROM plans 
       INNER JOIN frequency_types 
                  ON plans.frequency_type_id = frequency_types.id
       INNER JOIN locations 
                  ON plans.location_id = locations.id                         
 WHERE plans.active = true AND 
       plans.helper_c_id IS NOT NULL             