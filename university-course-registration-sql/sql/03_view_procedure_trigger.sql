/* View, stored procedure and trigger */
USE PROJECT_01;
GO

/* VIEW: student schedules combined from 6 tables */
CREATE VIEW StudentScheduleView AS
SELECT
    s.FirstName,
    s.LastName,
    c.CourseName,
    t.FirstName AS TeacherName,
    sem.SemesterName,
    cl.RoomNumber,
    cl.Building
FROM Enrollments e
JOIN Students   s   ON e.StudentID   = s.StudentID
JOIN Courses    c   ON e.CourseID    = c.CourseID
JOIN Teachers   t   ON e.TeacherID   = t.TeacherID
JOIN Semesters  sem ON e.SemesterID  = sem.SemesterID
JOIN Classrooms cl  ON e.ClassroomID = cl.ClassroomID;
GO

/* PROCEDURE: controlled insertion of a new enrollment */
CREATE PROCEDURE EnrollStudent
    @StudentID   INT,
    @CourseID    INT,
    @TeacherID   INT,
    @SemesterID  INT,
    @ClassroomID INT
AS
BEGIN
    INSERT INTO Enrollments (StudentID, CourseID, TeacherID, SemesterID, ClassroomID)
    VALUES (@StudentID, @CourseID, @TeacherID, @SemesterID, @ClassroomID);
END;
GO

/* TRIGGER: a student cannot take more than 5 courses per semester */
CREATE TRIGGER LimitCourses
ON Enrollments
AFTER INSERT
AS
BEGIN
    IF EXISTS (
        SELECT e.StudentID, e.SemesterID
        FROM Enrollments e
        JOIN inserted i
          ON e.StudentID  = i.StudentID
         AND e.SemesterID = i.SemesterID
        GROUP BY e.StudentID, e.SemesterID
        HAVING COUNT(*) > 5
    )
    BEGIN
        RAISERROR('A student cannot enroll in more than 5 courses per semester.', 16, 1);
        ROLLBACK TRANSACTION;
    END
END;
GO
