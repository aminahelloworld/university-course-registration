# University Course Registration System (SQL)

A relational database for managing university course registration: faculties, students, teachers, courses, semesters, classrooms, enrollments and grades. Built in SQL Server (T-SQL) as a Database Systems project at Vistula University.

## Key features

- **8 normalized tables** in Third Normal Form (3NF), connected with primary and foreign keys
- **View** `StudentScheduleView`: shows each student's schedule by joining 6 tables
- **Stored procedure** `EnrollStudent`: safe, parameterized insertion of new enrollments
- **Trigger** `LimitCourses`: automatically blocks a student from enrolling in more than 5 courses per semester and rolls back the transaction
- **Test dataset**: 7 test cases covering normal operations and the blocked 6th enrollment

## ER diagram

![ER diagram](docs/er-diagram.png)

## Enrollment logic

![Flowchart](docs/flowchart.png)

## Files

| File | What it does |
|---|---|
| `sql/01_schema.sql` | Creates the database and all tables |
| `sql/02_sample_data.sql` | Inserts sample data (10 rows per table) |
| `sql/03_view_procedure_trigger.sql` | Creates the view, stored procedure and trigger |
| `sql/04_tests.sql` | Test queries |

## How to run

Run the scripts in order (01 → 04) in SQL Server Management Studio or Azure Data Studio.

## What I learned

- Designing a database from requirements and normalizing it to 3NF
- Enforcing business rules inside the database with triggers
- Writing reusable logic with stored procedures and views
- Testing a database with normal and edge cases

## Possible improvements

- Detect timetable conflicts (two courses at the same time)
- Track attendance and exam attempts
- Support several teachers per course
