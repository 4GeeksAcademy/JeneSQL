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

## Queries - Aggregation across tables
## Queries - Data Integrity
