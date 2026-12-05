/* Test dataset */
USE PROJECT_01;
GO

-- 1) The view combines data from Students, Courses, Teachers, Semesters and Classrooms
SELECT * FROM StudentScheduleView;

-- 2) Add a new student to test the procedure on a fresh record
INSERT INTO Students (FirstName, LastName, Email, FacultyID)
VALUES ('Test','Student','test@student.com',1);
SELECT * FROM Students;

-- 3) The procedure inserts a new enrollment using input parameters
EXEC EnrollStudent @StudentID = 11, @CourseID = 1, @TeacherID = 1, @SemesterID = 1, @ClassroomID = 1;
SELECT * FROM Enrollments WHERE StudentID = 11;

-- 4) Enroll the same student in five courses in one semester (allowed)
EXEC EnrollStudent 11,2,2,1,2;
EXEC EnrollStudent 11,3,3,1,3;
EXEC EnrollStudent 11,4,4,1,4;
EXEC EnrollStudent 11,5,5,1,5;

-- 5) A sixth course in the same semester must be blocked by the trigger
EXEC EnrollStudent 11,6,6,1,6;

-- 6) Number of students enrolled in each course
SELECT c.CourseName, COUNT(e.StudentID) AS StudentCount
FROM Enrollments e
JOIN Courses c ON e.CourseID = c.CourseID
GROUP BY c.CourseName;

-- 7) Students who do not have grades yet
SELECT s.FirstName, s.LastName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Grades g      ON e.EnrollmentID = g.EnrollmentID
WHERE g.Grade IS NULL;
