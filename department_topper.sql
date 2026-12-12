
SELECT d.dept_name, s.name, s.marks
FROM students s
JOIN departments d ON s.dept_id = d.id
WHERE s.marks = (SELECT MAX(marks) FROM students
                 WHERE dept_id = s.dept_id);
