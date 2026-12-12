
SELECT marks, COUNT(*) AS total
FROM students
GROUP BY marks
HAVING COUNT(*) > 1;
