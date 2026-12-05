/* University Course Registration System - schema (SQL Server / T-SQL) */
CREATE DATABASE PROJECT_01;
GO
USE PROJECT_01;
GO

CREATE TABLE Faculties (
    FacultyID   INT NOT NULL IDENTITY PRIMARY KEY,
    FacultyName VARCHAR(100) NOT NULL
);

CREATE TABLE Students (
    StudentID INT NOT NULL IDENTITY PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName  VARCHAR(50) NOT NULL,
    Email     VARCHAR(100) NOT NULL UNIQUE,
    FacultyID INT NOT NULL,
    FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID)
);

CREATE TABLE Teachers (
    TeacherID INT NOT NULL IDENTITY PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName  VARCHAR(50) NOT NULL,
    FacultyID INT NOT NULL,
    FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID)
);

CREATE TABLE Courses (
    CourseID   INT NOT NULL IDENTITY PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    Credits    INT NOT NULL,
    FacultyID  INT NOT NULL,
    FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID)
);

CREATE TABLE Semesters (
    SemesterID   INT NOT NULL IDENTITY PRIMARY KEY,
    SemesterName VARCHAR(50) NOT NULL
);

CREATE TABLE Classrooms (
    ClassroomID INT NOT NULL IDENTITY PRIMARY KEY,
    RoomNumber  VARCHAR(20) NOT NULL,
    Building    VARCHAR(50) NOT NULL,
    Capacity    INT NOT NULL
);

CREATE TABLE Enrollments (
    EnrollmentID INT NOT NULL IDENTITY PRIMARY KEY,
    StudentID    INT NOT NULL,
    CourseID     INT NOT NULL,
    TeacherID    INT NOT NULL,
    SemesterID   INT NOT NULL,
    ClassroomID  INT NOT NULL,
    EnrollDate   DATE DEFAULT GETDATE(),
    FOREIGN KEY (StudentID)   REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)    REFERENCES Courses(CourseID),
    FOREIGN KEY (TeacherID)   REFERENCES Teachers(TeacherID),
    FOREIGN KEY (SemesterID)  REFERENCES Semesters(SemesterID),
    FOREIGN KEY (ClassroomID) REFERENCES Classrooms(ClassroomID)
);

CREATE TABLE Grades (
    GradeID      INT NOT NULL IDENTITY PRIMARY KEY,
    EnrollmentID INT NOT NULL,
    Grade        DECIMAL(3,1) NOT NULL,
    FOREIGN KEY (EnrollmentID) REFERENCES Enrollments(EnrollmentID)
);
GO
