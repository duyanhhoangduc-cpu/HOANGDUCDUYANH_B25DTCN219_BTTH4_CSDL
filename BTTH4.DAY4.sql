create database btth4;
use btth4;

SELECT *
FROM students
WHERE age < (
    SELECT age
    FROM students
    WHERE student_id = 'SV001'
);

SELECT s.full_name, s.student_id, e.score
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Tiếng Anh Giao Tiếp'
AND e.score = (
    SELECT MAX(e2.score)
    FROM enrollments e2
    JOIN courses c2 ON e2.course_id = c2.course_id
    WHERE c2.course_name = 'Tiếng Anh Giao Tiếp'
);

SELECT *
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.student_id
);


DELETE FROM enrollments
WHERE course_id = (
    SELECT course_id
    FROM courses
    WHERE course_name = 'Triết học'
);

DELETE FROM courses
WHERE course_name = 'Triết học';
