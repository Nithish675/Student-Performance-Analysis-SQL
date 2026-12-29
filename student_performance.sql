CREATE DATABASE project;
USE project;

SELECT school,sex,age,address,passed
FROM student_data;


SELECT * FROM student_data
WHERE age >17;


SELECT * FROM student_data
WHERE school = "GP" AND sex = "F";


SELECT * FROM student_data
WHERE studytime > 2 AND failures = 0;


SELECT * FROM student_data
WHERE Medu > 3 OR Fedu > 3;


SELECT * FROM student_data
WHERE traveltime BETWEEN 1 AND 2;

SELECT * FROM student_data
WHERE internet = "yes" AND passed = "yes";


SELECT * FROM student_data
WHERE absences >10
ORDER BY absences DESC;


SELECT * FROM student_data
WHERE absences >10
ORDER BY absences DESC
LIMIT 10;



SELECT school,MAX(absences)
FROM student_data
GROUP BY school;


SELECT school,MAX(absences)
FROM student_data
GROUP BY school;



SELECT COUNT(*) AS Total_Student
FROM student_data;


SELECT AVG(age) AS 




SELECT MAX(absences) AS Maximum_Absences,MIN(absences) AS Minimum_Absences
FROM student_data;





SELECT school,COUNT(*) AS Total_Students
FROM student_data
GROUP BY school;




SELECT Mjob,COUNT(*) AS Number_of_Students
FROM student_data
GROUP BY Mjob;


SELECT sex,AVG(absences) AS Average_Absences
FROM student_data
GROUP BY sex;



SELECT passed,COUNT(*) AS pass_and_fail
FROM student_data
GROUP BY passed;




SELECT school,AVG(studytime) AS Average_Studytime
FROM student_data
GROUP BY school
HAVING AVG(studytime) > 2;



CREATE TABLE student_details (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50)
);

INSERT INTO student_details (student_id, student_name)
VALUES 
    (1, 'Aarav'),
    (2, 'Diya'),
    (3, 'Rohan'),
    (4, 'Sneha'),
    (5, 'Karthik'),
    (6, 'Ananya'),
    (7, 'Vikram'),
    (8, 'Priya'),
    (9, 'Siddharth'),
    (10, 'Meera');
    
SELECT * FROM student_details;
SELECT 
    s.school, 
    s.sex, 
    s.age, 
    s.passed, 
    d.student_id, 
    d.student_name
FROM student_data s
INNER JOIN student_details d 
    ON s.student_id = d.student_id;
    
    
    
    
    
SELECT * 
FROM student_data
LEFT JOIN student_details
ON student_data.student_id = student_details.student_id;



