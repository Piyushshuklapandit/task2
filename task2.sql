CREATE TABLE Students (
    StudentID SERIAL PRIMARY KEY,
    Name VARCHAR(50),
    Gender CHAR(1),
    Age INT,
    Grade VARCHAR(2),
    MathScore INT,
    ScienceScore INT,
    EnglishScore INT
);

INSERT INTO Students (Name, Gender, Age, Grade, MathScore, ScienceScore, EnglishScore)
VALUES
('Piyush','M',20,'A',90,85,88),
('Rahul','M',21,'B',75,80,70),
('Priya','F',19,'A',95,92,90),
('Anjali','F',20,'B',82,78,84),
('Rishi','M',22,'C',60,65,58),
('Sneha','F',21,'A',88,91,86),
('Amit','M',20,'B',79,73,81),
('Neha','F',19,'A',91,94,89),
('Karan','M',21,'C',55,62,60),
('Simran','F',20,'B',84,87,83);

SELECT * FROM Students;

SELECT
AVG(MathScore) AS AvgMath,
AVG(ScienceScore) AS AvgScience,
AVG(EnglishScore) AS AvgEnglish
FROM Students;

SELECT *,
(MathScore + ScienceScore + EnglishScore) AS Total
FROM Students
ORDER BY Total DESC
LIMIT 1;

SELECT Grade, COUNT(*) AS TotalStudents
FROM Students
GROUP BY Grade;

SELECT Gender,
AVG((MathScore + ScienceScore + EnglishScore)/3.0) AS AvgScore
FROM Students
GROUP BY Gender;

SELECT *
FROM Students
WHERE MathScore > 80;

UPDATE Students
SET Grade='A'
WHERE StudentID=2

SELECT * FROM Students WHERE StudentID=2;

CREATE TABLE courses (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

SELECT * FROM courses;

INSERT INTO courses(name)
VALUES
('Database Management'),
('Python'),
('Java'),
('Data Analytics'),
('Machine Learning');

SELECT * FROM courses;

CREATE TABLE enrollments (
    student_id INT,
    course_id INT,
    grade INT,
    PRIMARY KEY(student_id, course_id),
    FOREIGN KEY(student_id) REFERENCES Students(StudentID),
    FOREIGN KEY(course_id) REFERENCES courses(id)
);

INSERT INTO enrollments (student_id, course_id, grade)
VALUES
(1,1,85),
(1,2,90),
(2,1,65),
(2,3,72),
(3,2,95),
(3,4,88),
(4,1,35),
(4,5,50),
(5,3,60),
(5,4,58),
(6,2,91),
(6,5,86),
(7,3,79),
(8,4,94),
(9,1,55),
(10,5,83);


SELECT * FROM enrollments;


SELECT
    s.StudentID,
    s.Name,
    c.name AS CourseName,
    e.grade
FROM Students s
JOIN enrollments e
ON s.StudentID = e.student_id
JOIN courses c
ON c.id = e.course_id
ORDER BY c.name;

SELECT
    c.name AS CourseName,
    ROUND(AVG(e.grade),2) AS AverageGrade
FROM courses c
JOIN enrollments e
ON c.id = e.course_id
GROUP BY c.name
ORDER BY AverageGrade DESC;

SELECT
    s.StudentID,
    s.Name,
    ROUND(AVG(e.grade),2) AS AverageGrade
FROM Students s
JOIN enrollments e
ON s.StudentID = e.student_id
GROUP BY s.StudentID, s.Name
ORDER BY AverageGrade DESC
LIMIT 3;

SELECT
COUNT(DISTINCT student_id) AS FailedStudents
FROM enrollments
WHERE grade < 40;

SELECT * FROM Students;
SELECT * FROM courses;
SELECT * FROM enrollments;













