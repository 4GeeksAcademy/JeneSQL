# Query Analysis

## Enrollment to Intro to Python
| id | student_id | student_name | student_email                     | course_id | course_title    | category    | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor  |
| -- | ---------- | ------------ | --------------------------------- | --------- | --------------- | ----------- | --------------- | --------------------- | ------ | ---------------- | ----------- |
| 1  | 1          | Emily Watson | emily.watson@student.edutrack.com | 1         | Intro to Python | Programming | 2024-03-10      | 85                    | true   | 49.99            | Marta López |
| 3  | 2          | Klaus Weber  | klaus.weber@student.edutrack.com  | 1         | Intro to Python | Programming | 2024-03-12      | 92                    | true   | 49.99            | Marta López |
| 8  | 4          | Marco Rossi  | marco.rossi@student.edutrack.com  | 1         | Intro to Python | Programming | 2024-08-09      | 88                    | true   | 49.99            | Marta López |
| 13 | 8          | James Miller | james.miller@test.com             | 1         | Intro to Python | Programming | 2024-05-22      | 30                    | false  | 49.99            | Marta López |
| 15 | 7          | Priya Sharma | priya.sharma@student.edutrack.com | 1         | Intro to Python | Programming | 2025-01-10      | 55                    | false  | 49.99            | Marta López |

## Completion under 10 %
| id | student_id | student_name    | student_email                        | course_id | course_title          | category  | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor   |
| -- | ---------- | --------------- | ------------------------------------ | --------- | --------------------- | --------- | --------------- | --------------------- | ------ | ---------------- | ------------ |
| 5  | 3          | Lucia Fernandes | lucia.fernandes@student.edutrack.com | 2         | Web Design Basics     | Design    | 2024-06-20      | 5                     | false  | 39.99            | Carlos Vega  |
| 6  | 3          | Lucia Fernandes | lucia.fernandes@student.edutrack.com | 4         | Digital Marketing 101 | Marketing | 2024-07-01      | 3                     | false  | 29.99            | Lucia Prades |
| 10 | 5          | Yuki Nakamura   | yuki.nakamura@student.edutrack.com   | 6         | UI/UX Fundamentals    | Design    | 2024-10-11      | 0                     | false  | 44.99            | null         |
| 11 | 6          | Pierre Dubois   | pierre.dubois@student.edutrack.com   | 6         | UI/UX Fundamentals    | Design    | 2024-11-05      | 0                     | false  | 44.99            | null         |

## Enrollments with Instructor = NULL
| id | student_id | student_name  | student_email                      | course_id | course_title       | category | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor |
| -- | ---------- | ------------- | ---------------------------------- | --------- | ------------------ | -------- | --------------- | --------------------- | ------ | ---------------- | ---------- |
| 10 | 5          | Yuki Nakamura | yuki.nakamura@student.edutrack.com | 6         | UI/UX Fundamentals | Design   | 2024-10-11      | 0                     | false  | 44.99            | null       |
| 11 | 6          | Pierre Dubois | pierre.dubois@student.edutrack.com | 6         | UI/UX Fundamentals | Design   | 2024-11-05      | 0                     | false  | 44.99            | null       |

## High Completion percentage with passed = false
| id | student_id | student_name  | student_email                      | course_id | course_title           | category    | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor  |
| -- | ---------- | ------------- | ---------------------------------- | --------- | ---------------------- | ----------- | --------------- | --------------------- | ------ | ---------------- | ----------- |
| 2  | 1          | Emily Watson  | emily.watson@student.edutrack.com  | 2         | Web Design Basics      | Design      | 2024-04-15      | 60                    | false  | 39.99            | Carlos Vega |
| 15 | 7          | Priya Sharma  | priya.sharma@student.edutrack.com  | 1         | Intro to Python        | Programming | 2025-01-10      | 55                    | false  | 49.99            | Marta López |
| 9  | 5          | Yuki Nakamura | yuki.nakamura@student.edutrack.com | 3         | Data Analysis with SQL | Data        | 2024-09-03      | 45                    | false  | 59.99            | Marta López |
| 17 | 1          | Emily Watson  | emily.watson@student.edutrack.com  | 5         | Advanced Python        | Programming | 2025-03-05      | 40                    | false  | 69.99            | Carlos Vega |
| 13 | 8          | James Miller  | james.miller@test.com              | 1         | Intro to Python        | Programming | 2024-05-22      | 30                    | false  | 49.99            | Marta López |

## Enrollment date descending
| id | student_id | student_name  | student_email                      | course_id | course_title           | category    | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor  |
| -- | ---------- | ------------- | ---------------------------------- | --------- | ---------------------- | ----------- | --------------- | --------------------- | ------ | ---------------- | ----------- |
| 15 | 7          | Priya Sharma  | priya.sharma@student.edutrack.com  | 1         | Intro to Python        | Programming | 2025-01-10      | 55                    | false  | 49.99            | Marta López |
| 16 | 6          | Pierre Dubois | pierre.dubois@student.edutrack.com | 3         | Data Analysis with SQL | Data        | 2025-02-20      | 20                    | false  | 59.99            | Marta López |
| 17 | 1          | Emily Watson  | emily.watson@student.edutrack.com  | 5         | Advanced Python        | Programming | 2025-03-05      | 40                    | false  | 69.99            | Carlos Vega |

# Queries - Data Correction
## Insert missing record
Success. No rows returned

| id | student_id | student_name    | student_email                        | course_id | course_title    | category    | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor  |
| -- | ---------- | --------------- | ------------------------------------ | --------- | --------------- | ----------- | --------------- | --------------------- | ------ | ---------------- | ----------- |
| 18 | 3          | Lucia Fernandes | lucia.fernandes@student.edutrack.com | 5         | Advanced Python | Programming | 2025-04-01      | 0                     | false  | 69.99            | Carlos Vega |

## Delete all @test.com emails
Success. No rows returned


# Queries - Aggregation and Reporting

## Count Group Categories
| category    | count |
| ----------- | ----- |
| Marketing   | 2     |
| Programming | 7     |
| Design      | 4     |
| Data        | 3     |

## Average Completion by course course_title
| course_title           | avg                    |
| ---------------------- | ---------------------- |
| Data Analysis with SQL | 47.6666666666666667    |
| Web Design Basics      | 32.5000000000000000    |
| Digital Marketing 101  | 36.5000000000000000    |
| Advanced Python        | 45.0000000000000000    |
| UI/UX Fundamentals     | 0.00000000000000000000 |
| Intro to Python        | 80.0000000000000000    |

## Courses with morethan 3 enrollments
| course_title    | count |
| --------------- | ----- |
| Intro to Python | 4     |

## Total revenue
| category    | sum    |
| ----------- | ------ |
| Marketing   | 59.98  |
| Programming | 409.93 |
| Design      | 169.96 |
| Data        | 179.97 |