CREATE DATABASE UniversityDB;
GO
USE UniversityDB;
GO

-- Departments Table
CREATE TABLE Departments (
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName NVARCHAR(100) NOT NULL UNIQUE,
    OfficeLocation NVARCHAR(100),
    HeadOfDepartment NVARCHAR(100),
    CreatedAt DATE DEFAULT GETDATE()
);

-- Lecturers Table
CREATE TABLE Lecturers (
    LecturerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) UNIQUE NOT NULL,
    DepartmentID INT FOREIGN KEY REFERENCES Departments(DepartmentID) ON DELETE SET NULL ON UPDATE CASCADE,
    HireDate DATE NOT NULL,
    Salary DECIMAL(10,2) CHECK (Salary >= 0),
    Office NVARCHAR(50)
);

-- Courses Table
CREATE TABLE Courses (
    CourseID INT IDENTITY(1,1) PRIMARY KEY,
    CourseCode NVARCHAR(20) UNIQUE NOT NULL,
    CourseName NVARCHAR(100) NOT NULL,
    CreditHours INT CHECK (CreditHours BETWEEN 1 AND 6),
    DepartmentID INT FOREIGN KEY REFERENCES Departments(DepartmentID),
    LecturerID INT FOREIGN KEY REFERENCES Lecturers(LecturerID),
    Semester NVARCHAR(20)
);

-- Students Table
CREATE TABLE Students (
    StudentID INT IDENTITY(1,1) PRIMARY KEY,
    AdmissionNumber NVARCHAR(20) UNIQUE NOT NULL,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Gender CHAR(1) CHECK (Gender IN ('M','F')),
    DateOfBirth DATE,
    Email NVARCHAR(100) UNIQUE NOT NULL,
    DepartmentID INT FOREIGN KEY REFERENCES Departments(DepartmentID),
    AdmissionDate DATE DEFAULT GETDATE(),
    Scholarship BIT DEFAULT 0
);

-- Enrollments Table
CREATE TABLE Enrollments (
    EnrollmentID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT FOREIGN KEY REFERENCES Students(StudentID) ON DELETE CASCADE,
    CourseID INT FOREIGN KEY REFERENCES Courses(CourseID) ON DELETE CASCADE,
    EnrollmentDate DATE DEFAULT GETDATE(),
    Grade CHAR(1) CHECK (Grade IN ('A','B','C','D','E','F')),
    Semester NVARCHAR(20)
);

-- Task Three(populate the data)
INSERT INTO Departments (DepartmentName, OfficeLocation, HeadOfDepartment) VALUES
('Computer Science', 'Block A', 'Dr. Smith'),
('Information Technology', 'Block B', 'Dr. Kamau'),
('Business Administration', 'Block C', 'Dr. Patel'),
('Mathematics', 'Block D', 'Dr. Wang'),
('Physics', 'Block E', 'Dr. Hassan');


-- Insert Lecturers
INSERT INTO Lecturers (FirstName, LastName, Email, DepartmentID, HireDate, Salary, Office) VALUES
('John', 'Doe', 'jdoe@university.edu', 1, '2018-06-15', 120000.00, 'A101'),
('Grace', 'Kamau', 'gkamau@university.edu', 2, '2019-09-10', 115000.00, 'B204'),
('Raj', 'Patel', 'rpatel@university.edu', 3, '2020-01-25', 98000.00, 'C303'),
('Emily', 'Wang', 'ewang@university.edu', 4, '2017-03-14', 125000.00, 'D410'),
('Omar', 'Hassan', 'ohassan@university.edu', 5, '2016-11-01', 110000.00, 'E502'),
('Sarah', 'Ngugi', 'sngugi@university.edu', 1, '2021-02-18', 95000.00, 'A102');

-- Insert Courses
INSERT INTO Courses (CourseCode, CourseName, CreditHours, DepartmentID, LecturerID, Semester) VALUES
('CS101', 'Introduction to Programming', 3, 1, 1, 'Semester 1'),
('CS201', 'Database Systems', 3, 1, 6, 'Semester 2'),
('IT102', 'Networking Fundamentals', 4, 2, 2, 'Semester 1'),
('IT202', 'Cybersecurity Basics', 3, 2, 2, 'Semester 2'),
('BA101', 'Principles of Management', 3, 3, 3, 'Semester 1'),
('MATH101', 'Calculus I', 4, 4, 4, 'Semester 1'),
('PHYS101', 'Classical Mechanics', 4, 5, 5, 'Semester 1'),
('MATH202', 'Linear Algebra', 3, 4, 4, 'Semester 2');

-- Insert Students
INSERT INTO Students (AdmissionNumber, FirstName, LastName, Gender, DateOfBirth, Email, DepartmentID, AdmissionDate, Scholarship) VALUES
('S001', 'Alice', 'Mwangi', 'F', '2002-05-10', 'amwangi@university.edu', 1, '2021-08-15', 1),
('S002', 'Brian', 'Ochieng', 'M', '2001-07-20', 'bochieng@university.edu', 1, '2020-08-15', 0),
('S003', 'Clara', 'Wambui', 'F', '2003-01-12', 'cwambui@university.edu', 2, '2022-08-15', 1),
('S004', 'David', 'Mutua', 'M', '2001-10-30', 'dmutua@university.edu', 3, '2020-08-15', 0),
('S005', 'Esther', 'Njoki', 'F', '2002-04-05', 'enjoki@university.edu', 4, '2021-08-15', 0),
('S006', 'Felix', 'Muriuki', 'M', '2002-03-18', 'fmuriuki@university.edu', 5, '2021-08-15', 1),
('S007', 'Grace', 'Otieno', 'F', '2003-08-09', 'gotieno@university.edu', 2, '2022-08-15', 0),
('S008', 'Henry', 'Kimani', 'M', '2001-11-23', 'hkimani@university.edu', 3, '2020-08-15', 1),
('S009', 'Ivy', 'Achieng', 'F', '2002-09-27', 'iachieng@university.edu', 4, '2021-08-15', 0),
('S010', 'James', 'Mworia', 'M', '2003-02-15', 'jmworia@university.edu', 1, '2022-08-15', 0);

-- Insert Enrollments
INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate, Grade, Semester) VALUES
(1, 1, '2022-09-10', 'A', 'Semester 1'),
(1, 2, '2023-01-12', 'B', 'Semester 2'),
(2, 1, '2022-09-11', 'C', 'Semester 1'),
(2, 6, '2023-02-10', 'B', 'Semester 2'),
(3, 3, '2022-09-12', 'A', 'Semester 1'),
(3, 4, '2023-02-11', 'A', 'Semester 2'),
(4, 5, '2020-09-15', 'B', 'Semester 1'),
(4, 2, '2021-02-15', 'A', 'Semester 2'),
(5, 6, '2021-09-10', 'C', 'Semester 1'),
(5, 8, '2022-02-12', 'B', 'Semester 2'),
(6, 7, '2021-09-11', 'A', 'Semester 1'),
(7, 3, '2022-09-14', 'B', 'Semester 1'),
(8, 5, '2020-09-12', 'A', 'Semester 1'),
(9, 8, '2021-09-13', 'C', 'Semester 1'),
(10, 2, '2022-09-15', 'B', 'Semester 1');

--task 4(data retrival)
--list all students by reg date
--List all students, ordered by registration date (newest first).
--SELECT AdmissionDate FROM Students ORDER BY AdmissionDate DESC
SELECT StudentID,FirstName,LastName,AdmissionNumber,AdmissionDate FROM Students ORDER BY AdmissionDate DESC

--Retrieve all male students enrolled in any Computer Science course
SELECT DISTINCT Students.StudentID, Students.FirstName, Students.LastName, Students.Gender FROM Students, Departments, Enrollments, Courses
WHERE Students.DepartmentID = Departments.DepartmentID AND Enrollments.StudentID = Students.StudentID AND Enrollments.CourseID = Courses.CourseID AND Students.Gender = 'M'AND Departments.DepartmentName = 'Computer Science';


--Show the number of students in each department
SELECT Departments.DepartmentName, COUNT(Students.StudentID) AS NumberOfStudents FROM Departments
LEFT JOIN Students ON Departments.DepartmentID = Students.DepartmentID GROUP BY Departments.DepartmentName;


--Display each course and the name of the lecturer teaching it
SELECT Courses.CourseName, Lecturers.FirstName, Lecturers.LastName FROM Courses
INNER JOIN Lecturers ON Courses.LecturerID = Lecturers.LecturerID;

--List students who have not enrolled in any course
SELECT Students.StudentID, Students.FirstName, Students.LastName FROM Students
LEFT JOIN Enrollments ON Students.StudentID = Enrollments.StudentID WHERE Enrollments.EnrollmentID IS NULL;

--6 Retrieve all lecturers who teach more than 2 courses.
SELECT Lecturers.LecturerID, Lecturers.FirstName, Lecturers.LastName, COUNT(Courses.CourseID) AS TotalCourses FROM Lecturers
INNER JOIN Courses ON Lecturers.LecturerID = Courses.LecturerID GROUP BY Lecturers.LecturerID, Lecturers.FirstName, Lecturers.LastName
HAVING COUNT(Courses.CourseID) > 2;

--7 Find the department offering the highest number of courses.
SELECT TOP 1 Departments.DepartmentName, COUNT(Courses.CourseID) AS TotalCourses FROM Departments
INNER JOIN Courses ON Departments.DepartmentID = Courses.DepartmentID GROUP BY Departments.DepartmentName ORDER BY TotalCourses DESC;

--8 Display all enrollments with student name, course title, lecturer name, and grade
SELECT Students.FirstName AS StudentFirstName, Students.LastName AS StudentLastName, Courses.CourseName,Lecturers.FirstName AS LecturerFirstName,Lecturers.LastName AS LecturerLastName,Enrollments.Grade FROM Enrollments
INNER JOIN Students ON Enrollments.StudentID = Students.StudentID
INNER JOIN Courses ON Enrollments.CourseID = Courses.CourseID
INNER JOIN Lecturers ON Courses.LecturerID = Lecturers.LecturerID;

--9 Show students whose email domain is “@gmail.com”.
SELECT StudentID, FirstName, LastName, Email FROM Students
WHERE Email LIKE '%@gmail.com';

--10 Retrieve all students born after the year 2000.
SELECT StudentID, FirstName, LastName, DateOfBirth FROM Students WHERE YEAR(DateOfBirth) > 2000;

-- TASK 5: Data Manipulation
--Add a new column for PhoneNumber in the Students table.
ALTER TABLE Students
ADD PhoneNumber VARCHAR(15);

--INSERT INTO Students(PhoneNumber)
--VALUES(078)

--Change one student’s department.
UPDATE Students
SET  DepartmentID= 1
WHERE  StudentID= 3;

--Update all students in “Information Technology” to have Scholarship = TRUE.
UPDATE Students
SET Scholarship = 1
WHERE DepartmentID = (
    SELECT DepartmentID FROM Departments WHERE DepartmentName = 'Information Technology'
);


-- Remove a lecturer who has no assigned courses.
DELETE FROM Lecturers WHERE LecturerID NOT IN (SELECT LecturerID FROM Courses);

--Update grades for all students who scored below 50 to “FAIL”.
--i didnt use numeric values im replicating it for Having an E to set to F for fail
UPDATE Enrollments
SET Grade = 'F'
WHERE Grade IN ('E');

--Table Modification and Maintenance
-- 1. Rename the Courses table to Subjects.
--ALTER TABLE Courses RENAME TO Subjects;
-- SELECT TABLE_SCHEMA, TABLE_NAME
-- FROM INFORMATION_SCHEMA.TABLES
-- WHERE TABLE_NAME IN ('Courses','Subjects');

-- Using sp_rename (System Stored Procedure): This is the most common method in SQL Server.
--sp_rename renames the object but does not automatically update text inside stored procedures, views, functions, or application code that reference the old name
EXEC sp_rename 'dbo.Courses', 'Subjects';

--check if table exists
-- SELECT TABLE_SCHEMA, TABLE_NAME
-- FROM INFORMATION_SCHEMA.TABLES
-- WHERE TABLE_NAME IN ('Courses','Subjects');

-- 2. Drop a constraint from the Students table.
ALTER TABLE Students
DROP CONSTRAINT UQ__Students__Email;

-- 3. Temporarily remove all enrollment data (without deleting the table).
TRUNCATE TABLE Enrollments;
-- 4. Permanently delete the Enrollments table and recreate it from scratch.
DROP TABLE Enrollments;

--recreate the table again
CREATE TABLE Enrollments (
    EnrollmentID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    Grade VARCHAR(10)
);
-- SELECT * FROM Enrollments

-- 5. Backup the UniversityDB database.
BACKUP DATABASE UniversityDB
TO DISK = 'C:\Backups\UniversityDB.bak'
WITH FORMAT,
     MEDIANAME = 'SQLServerBackups',
     NAME = 'Backup of UniversityDB';


-- TASK 7: Reporting Queries
-- 1. Department performance report — show each department, total students, and average grade.
-- Department performance report
SELECT 
    d.DepartmentName,
    COUNT(s.StudentID) AS TotalStudents,
    AVG(
        CASE e.Grade
            WHEN 'A' THEN 90
            WHEN 'B' THEN 80
            WHEN 'C' THEN 70
            WHEN 'D' THEN 60
            WHEN 'E' THEN 50
            WHEN 'F' THEN 40
            ELSE NULL
        END
    ) AS AverageGrade
FROM Departments d
LEFT JOIN Students s ON d.DepartmentID = s.DepartmentID
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
GROUP BY d.DepartmentName;

-- 2. Lecturer workload report — show each lecturer and number of courses they teach.
SELECT 
l.FirstName + ' ' + l.LastName AS LecturerName,
COUNT(c.CourseID) AS TotalCourses
FROM Lecturers l
LEFT JOIN Courses c ON l.LecturerID = c.LecturerID
GROUP BY l.FirstName, l.LastName;

-- 3. Enrollment summary — show total enrollments per semester.

SELECT Semester, COUNT(*) AS TotalEnrollments
FROM Enrollments
GROUP BY Semester
ORDER BY Semester;

-- 4. Course popularity report — top 3 most-enrolled courses.
SELECT TOP 3 
c.CourseName,
COUNT(e.EnrollmentID) AS TotalStudents
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseName
ORDER BY TotalStudents DESC;

-- 5. Gender distribution of students in each department.
SELECT d.DepartmentName,
SUM(CASE WHEN s.Gender = 'M' THEN 1 ELSE 0 END) AS Male,
SUM(CASE WHEN s.Gender = 'F' THEN 1 ELSE 0 END) AS Female
FROM Departments d
LEFT JOIN Students s ON d.DepartmentID = s.DepartmentID
GROUP BY d.DepartmentName;
