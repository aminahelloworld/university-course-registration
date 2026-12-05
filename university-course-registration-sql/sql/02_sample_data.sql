/* Sample data (10 rows per table) */
USE PROJECT_01;
GO

INSERT INTO Faculties VALUES
('Computer Science'), ('Business'), ('Engineering'), ('Medicine'), ('Law'),
('Art'), ('Psychology'), ('Economics'), ('Music'), ('History');

INSERT INTO Semesters VALUES
('Fall 2025'), ('Spring 2026'), ('Fall 2026'), ('Spring 2027'), ('Fall 2027'),
('Spring 2028'), ('Fall 2028'), ('Spring 2029'), ('Fall 2029'), ('Spring 2030');

INSERT INTO Classrooms VALUES
('101','Main',30), ('102','Main',40), ('201','Science',35), ('202','Science',25),
('301','Law',50), ('302','Law',45), ('401','Arts',20), ('402','Arts',30),
('501','Music',15), ('502','Music',20);

INSERT INTO Students VALUES
('Alice','Green','alice@mail.com',1), ('Bob','Blue','bob@mail.com',2),
('Charlie','Red','charlie@mail.com',3), ('David','White','david@mail.com',4),
('Eve','Black','eve@mail.com',5), ('Frank','Gray','frank@mail.com',6),
('Grace','Pink','grace@mail.com',7), ('Hank','Brown','hank@mail.com',8),
('Ivy','Gold','ivy@mail.com',9), ('Jack','Silver','jack@mail.com',10);

INSERT INTO Teachers VALUES
('John','Smith',1), ('Anna','Brown',2), ('Peter','Wilson',3), ('Laura','Taylor',4),
('Mark','Lee',5), ('Kate','Miller',6), ('Paul','Davis',7), ('Sara','Moore',8),
('Tom','Anderson',9), ('Linda','Clark',10);

INSERT INTO Courses VALUES
('Databases',5,1), ('Marketing',4,2), ('Thermodynamics',5,3), ('Anatomy',6,4),
('Civil Law',5,5), ('Painting',3,6), ('Cognitive Psychology',4,7),
('Microeconomics',5,8), ('Music Theory',3,9), ('World History',4,10);

INSERT INTO Enrollments (StudentID, CourseID, TeacherID, SemesterID, ClassroomID) VALUES
(1,1,1,1,1), (1,2,2,1,2), (2,3,3,1,3), (3,4,4,1,4), (4,5,5,1,5),
(5,6,6,1,6), (6,7,7,1,7), (7,8,8,1,8), (8,9,9,1,9), (9,10,10,1,10);

INSERT INTO Grades VALUES
(1,5.0), (2,4.5), (3,3.0), (4,4.0), (5,3.5),
(6,2.5), (7,5.0), (8,4.0), (9,3.0), (10,4.5);
GO
