
SELECT d.dept_name, COUNT(s.id) AS total_students
FROM departments d
LEFT JOIN students s ON d.id = s.dept_id
GROUP BY d.dept_name;
