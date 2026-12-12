CREATE TABLE students (name VARCHAR(30), marks INT);

INSERT INTO students VALUES
('Anu', 91), ('Bala', 65), ('Chitra', 84), ('Deepak', 72);

SELECT MAX(marks) AS second_highest
FROM students
WHERE marks < (SELECT MAX(marks) FROM students);
