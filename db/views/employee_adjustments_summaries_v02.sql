SELECT employees.id,
       EXTRACT(MONTH FROM adjustments.date) as adjustment_month,
       EXTRACT(YEAR FROM adjustments.date) as adjustment_year,
       count(adjustments.id) as number_of_adjustments,
       sum(adjustments.amount) as total_adjustments
  FROM employees
       INNER JOIN adjustments 
                  ON employees.id = adjustments.employee_id
 WHERE amount != 0  AND 
       (employees.employment_end_date IS NULL OR employees.employment_end_date >= adjustments.date)
 GROUP BY employees.id,
       EXTRACT(MONTH FROM adjustments.date),
       EXTRACT(YEAR FROM adjustments.date)         