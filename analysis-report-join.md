# List of Queries

## Queries- INNER JOIN
### List of students with completion percentage
| student_name    | course_title           | completion_percentage |
| --------------- | ---------------------- | --------------------- |
| Emily Watson    | Intro to Python        | 85                    |
| Emily Watson    | Web Design Basics      | 60                    |
| Klaus Weber     | Intro to Python        | 92                    |
| Klaus Weber     | Data Analysis with SQL | 78                    |
| Lucia Fernandes | Web Design Basics      | 5                     |
| Lucia Fernandes | Digital Marketing 101  | 3                     |
| Marco Rossi     | Advanced Python        | 95                    |
| Marco Rossi     | Intro to Python        | 88                    |
| Yuki Nakamura   | Data Analysis with SQL | 45                    |
| Yuki Nakamura   | UI/UX Fundamentals     | 0                     |
| Pierre Dubois   | UI/UX Fundamentals     | 0                     |
| Priya Sharma    | Digital Marketing 101  | 70                    |
| Priya Sharma    | Intro to Python        | 55                    |
| Pierre Dubois   | Data Analysis with SQL | 20                    |
| Emily Watson    | Advanced Python        | 40                    |
| Lucia Fernandes | Advanced Python        | 0                     |
### Name and email of student who passed atleast one course with course title
| name         | email                             | passed_course_title    |
| ------------ | --------------------------------- | ---------------------- |
| Marco Rossi  | marco.rossi@student.edutrack.com  | Advanced Python        |
| Emily Watson | emily.watson@student.edutrack.com | Intro to Python        |
| Klaus Weber  | klaus.weber@student.edutrack.com  | Intro to Python        |
| Marco Rossi  | marco.rossi@student.edutrack.com  | Intro to Python        |
| Priya Sharma | priya.sharma@student.edutrack.com | Digital Marketing 101  |
| Klaus Weber  | klaus.weber@student.edutrack.com  | Data Analysis with SQL |

### Average completion percentage for instructor from highest to lowest
| instructor_name    | average_completion     |
| ------------------ | ---------------------- |
| Marta López        | 66.1428571428571429    |
| Carlos Vega        | 40.0000000000000000    |
| Lucia Prades       | 36.5000000000000000    |
| Pending assignment | 0.00000000000000000000 |

## Queries - LEFT JOIN
### Students registered but not enrolled
| id | name          | email                              |
| -- | ------------- | ---------------------------------- |
| 8  | Giulia Romano | giulia.romano@student.edutrack.com |

### Courses on catalog with no enrollment and sign up
| id | title           | category  |
| -- | --------------- | --------- |
| 7  | Email Campaigns | Marketing |

## Queries - Aggregation across tables
### Students enrolled in morethan one course
| name            | enrollment_count |
| --------------- | ---------------- |
| Lucia Fernandes | 3                |
| Yuki Nakamura   | 2                |
| Marco Rossi     | 2                |
| Pierre Dubois   | 2                |
| Klaus Weber     | 2                |
| Priya Sharma    | 2                |
| Emily Watson    | 3                |
### Calculate total revenue from monthly_fee from courses
| category    | total_revenue |
| ----------- | ------------- |
| Marketing   | 59.98         |
| Programming | 409.93        |
| Design      | 169.96        |
| Data        | 179.97        |

### List of instructor with their courses and students enrolled
| instructor_name    | total_students_enrolled |
| ------------------ | ----------------------- |
| Carlos Vega        | 5                       |
| Pending assignment | 2                       |
| Lucia Prades       | 2                       |
| Marta López        | 7                       |


## Queries - Data Integrity
### Enrollments where student_id doesnot match existing student
Success. No rows returned

### Enrollments where course_id doesnot match existing course
Success. No rows returned