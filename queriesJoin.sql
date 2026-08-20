# List of Queries

## Queries- INNER JOIN
### ### List of students with completion percentage

SELECT 
    s.name AS student_name,
    c.title AS course_title,
    e.completion_percentage
FROM enrollments e
INNER JOIN students s ON e.student_id = s.id
INNER JOIN courses c ON e.course_id = c.id;

### Name and email of student who passed atleast one course with course title
SELECT DISTINCT
    s.name,
    s.email,
    c.title AS passed_course_title
FROM enrollments e
INNER JOIN students s ON e.student_id = s.id
INNER JOIN courses c ON e.course_id = c.id
WHERE e.passed = TRUE;

### Average completion percentage for instructor from highest to lowest
SELECT 
    c.instructor_name,
    AVG(e.completion_percentage) AS average_completion
FROM enrollments e
INNER JOIN courses c ON e.course_id = c.id
GROUP BY c.instructor_name
ORDER BY average_completion DESC;


## Queries - LEFT JOIN
### Students registered but not enrolled
SELECT 
    s.id,
    s.name,
    s.email
FROM students s
LEFT JOIN enrollments e ON s.id = e.student_id
WHERE e.id IS NULL;

### Courses on catalog with no enrollment and sign up
SELECT 
    c.id,
    c.title,
    c.category
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
WHERE e.id IS NULL;

## Queries - Aggregation across tables
### Students enrolled in morethan one cours
SELECT 
    s.name,
    COUNT(e.id) AS enrollment_count
FROM students s
INNER JOIN enrollments e ON s.id = e.student_id
GROUP BY s.id, s.name
HAVING COUNT(e.id) > 1;

### Calculate total revenue from monthly_fee from courses
SELECT 
    c.category,
    SUM(c.monthly_fee) AS total_revenue
FROM enrollments e
INNER JOIN courses c ON e.course_id = c.id
GROUP BY c.category;

### List of instructor with their courses and students enrolled
SELECT 
    c.instructor_name,
    COUNT(e.student_id) AS total_students_enrolled
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.instructor_name;


## Queries - Data Integrity
### Enrollments where student_id doesnot match existing student
SELECT e.*
FROM enrollments e
LEFT JOIN students s ON e.student_id = s.id
WHERE s.id IS NULL;

### Enrollments where course_id doesnot match existing course
SELECT e.*
FROM enrollments e
LEFT JOIN courses c ON e.course_id = c.id
WHERE c.id IS NULL;