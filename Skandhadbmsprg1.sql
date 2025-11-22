CREATE DATABASE db_lab;
-- 3	1	13:37:03	CREATE DATABASE db_lab	1 row(s) affected	0.031 sec
USE db_lab;
-- 3	2	13:37:03	USE db_lab	0 row(s) affected	0.000 sec
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,             -- Unique identifier for each student
    FirstName VARCHAR(50),                 -- First name of the student
    LastName VARCHAR(50),                  -- Last name of the student
    Email VARCHAR(100) UNIQUE,             -- Email of the student, must be unique
    DateOfBirth DATE                       -- Date of birth of the student
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,              -- Unique identifier for each course
    CourseName VARCHAR(100),               -- Name of the course
    Credits INT                            -- Number of credits for the course
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,          -- Unique identifier for each enrollment
    StudentID INT,                         -- Foreign key referencing Students(StudentID)
    CourseID INT,                          -- Foreign key referencing Courses(CourseID)
    EnrollmentDate DATE,                   -- Date when the student enrolled in the course
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

SELECT * FROM Enrollments;
-- 3	6	13:37:04	SELECT * FROM Enrollments LIMIT 0, 1000	0 row(s) returned	0.000 sec / 0.000 sec
SELECT * FROM Students;
-- 3	7	13:37:04	SELECT * FROM Students LIMIT 0, 1000	0 row(s) returned	0.000 sec / 0.000 sec
SELECT * FROM Courses;
-- 3	8	13:37:04	SELECT * FROM Courses LIMIT 0, 1000	0 row(s) returned	0.000 sec / 0.000 sec

ALTER TABLE Students
ADD PhoneNumber VARCHAR(15); 

ALTER TABLE Courses
MODIFY Credits DECIMAL(3, 1); 

ALTER TABLE Enrollments
ADD CONSTRAINT UC_StudentCourse UNIQUE (StudentID, CourseID);

DROP TABLE Enrollments; 
DROP TABLE Courses;
