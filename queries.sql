# Queries - Reading and Filtering
## Enrollment for Intro to Python
 select * from enrollments where course_title = 'Intro to Python';

 ## Completion under 10 %
 select * from enrollments where completion_percentage < 10;


## Enrollments with Instructor = NULL
select * from enrollments where instructor is null;

## High Completion percentage with passed = false
select * from enrollments where passed = false order by completion_percentage desc limit 5;

## Enrollments descending
select * from enrollments where enrollment_date >= '2025-01-01' ;

# Queries - Data correction
## Insert missing record
insert into enrollments
(
  id, student_id, student_name, student_email,
  course_id, course_title, category,
  enrollment_date, completion_percentage, passed,
  monthly_fee_paid, instructor
)
values
(
  18, 3, 'Lucia Fernandes', 'lucia.fernandes@student.edutrack.com', 5, 'Advanced Python','Programming',
  '2025-04-01',0,false, 69.99, 'Carlos Vega'
)
select * from enrollments where id = '18';

## Update instructor
update enrollments set instructor = 'Pending assignment' where instructor is null;

## Delete all @test.com emails
delete from enrollments where id in (select id from enrollments where student_email ilike '%@test.com'); 

# Queries - Aggregation and Reporting

## Count Group Categories
select category, count(id) from enrollments group by category;

## Average Completion by course course_title
select course_title, avg(completion_percentage) from enrollments group by course_title;

## Courses with more than 3 enrollments
select course_title, count(course_title) from enrollments group by course_title having count(course_title) > 3;

## Total revenue
select category, sum(monthly_fee_paid) from enrollments group by category;