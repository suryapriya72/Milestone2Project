use classicmodels;
CREATE TABLE Student_Marks (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    subject VARCHAR(30),
    marks INT,
    exam_date DATE
);
INSERT INTO Student_Marks (student_id, student_name, subject, marks, exam_date)
VALUES
(1, 'Ravi Kumar', 'Maths', 85, '2025-03-10'),
(2, 'Priya Sharma', 'Science', 78, '2025-03-12'),
(3, 'Anil Reddy', 'English', 92, '2025-03-15'),
(4, 'Sneha Rao', 'Maths', 66, '2025-03-10'),
(5, 'Rahul Das', 'Science', 74, '2025-03-12');
show Tables;

SELECT 
    UPPER(student_name) AS Student_Name,
    marks + 5 As Marks_After_Bonus,
    YEAR(exam_date) As Exam_Year
FROM Student_Marks;

SELECT 
    subject AS Subject,
    SUM(marks) AS Total_Marks,
    AVG(marks) AS Average_Marks
FROM Student_Marks
GROUP BY subject;

SELECT     student_name,subject,marks
FROM Student_Marks
WHERE marks >= (
    SELECT AVG(marks) 
    FROM Student_Marks
);




