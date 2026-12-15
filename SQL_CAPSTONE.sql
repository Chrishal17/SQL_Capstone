

-- Section A

--CREATE TABLE DEPARTMENT (Dept_ID NUMBER PRIMARY KEY, Dept_Name VARCHAR2(50) UNIQUE NOT NULL, Location VARCHAR2(100));

--CREATE TABLE STUDENT(Student_ID NUMBER PRIMARY KEY,Student_Name VARCHAR2(100) NOT NULL,
--Email VARCHAR2(100) UNIQUE, Phone VARCHAR2(15),
--Admission_Date DATE,Fees NUMBER(10,2),Dept_ID NUMBER,CONSTRAINT fk_student_dept FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID));

--CREATE TABLE COURSE (Course_ID NUMBER PRIMARY KEY, Course_Name VARCHAR2(100), Duration NUMBER, Course_Fee NUMBER(10,2));

--CREATE TABLE ENROLLMENT (Enrollment_ID NUMBER PRIMARY KEY, Student_ID NUMBER, Course_ID NUMBER, Enrollment_Date DATE,
--Marks NUMBER(5,2), CONSTRAINT fk_enroll_student FOREIGN KEY (Student_ID) REFERENCES STUDENT(Student_ID), CONSTRAINT fk_enroll_course FOREIGN KEY (Course_ID) REFERENCES COURSE(Course_ID));

--ALTER TABLE STUDENT ADD CONSTRAINT chk_student_fees CHECK (Fees >= 0);

--ALTER TABLE COURSE ADD CONSTRAINT chk_course_fees CHECK (Course_Fee >= 0);

--ALTER TABLE ENROLLMENT ADD CONSTRAINT chk_marks CHECK (Marks BETWEEN 0 AND 100);




-- Section B

-- 6.Insert the departments
--INSERT INTO DEPARTMENT VALUES (1,'IT','Chennai');
--INSERT INTO DEPARTMENT VALUES (2,'CSE','Chennai');
--INSERT INTO DEPARTMENT VALUES (3,'ADS','Chennai');
--INSERT INTO DEPARTMENT VALUES (4,'ECE','Chennai');
--INSERT INTO DEPARTMENT VALUES (5,'EEE','Chennai');


--7. Real students name
--INSERT INTO STUDENT VALUES (101, 'Dharan M J', 'dharan.mj05@gmail.com', '1234567890', DATE '2026-01-10', 25000, 1);
--INSERT INTO STUDENT VALUES (102, 'Anna Reddy Rama Vardhan Reddy', 'vardhanannareddy@gmail.com', '9087654321', DATE '2026-01-10', 26000, 2);
--INSERT INTO STUDENT VALUES (103, 'Aravindaryya R', 'aravindaryya@gmail.com', '8097654321', DATE '2026-01-10', 27000, 3);
--INSERT INTO STUDENT VALUES (104, 'Chris Halden C', 'chrishalden11@gmail.com', '7098654321', DATE '2026-01-10', 28000, 1);
--INSERT INTO STUDENT VALUES (105, 'Dinesh Karthick V', 'dineshkarthick282005@gmail.com', '6098754321', DATE '2026-01-10', 29000, 2);
--INSERT INTO STUDENT VALUES (106, 'Dinesh K', 'ddk113311@gmail.com', '5098764321', DATE '2026-01-10', 25000, 3);
--INSERT INTO STUDENT VALUES (107, 'Amjath J', 'amjathofficial76@gmail.com', '4098765321', DATE '2026-01-10', 26000, 4);
--INSERT INTO STUDENT VALUES (108, 'Balamurugan T', 'tbalancemurugan2@gmail.com', '3098765421', DATE '2026-01-10', 27000, 5);
--INSERT INTO STUDENT VALUES (109, 'Balaji R', 'balajiramu05@gmail.com', '2098765431', DATE '2026-01-10', 28000, 4);
--INSERT INTO STUDENT VALUES (110, 'Barathraj L', 'lbarathraj2006@gmail.com', '1098765432', DATE '2026-01-10', 29000, 5);



--8. Insert courses
--INSERT INTO COURSE VALUES (201, 'Python', 6, 5000);
--INSERT INTO COURSE VALUES (202, 'Java', 4, 4500);
--INSERT INTO COURSE VALUES (203, 'Database', 5, 4000);
--INSERT INTO COURSE VALUES (204, 'Web', 3, 3500);
--INSERT INTO COURSE VALUES (205, 'Cloud', 6, 6000);


--9. Enrollments
--INSERT INTO ENROLLMENT VALUES (301, 101, 201, DATE '2026-02-10', 85);
--INSERT INTO ENROLLMENT VALUES (302, 102, 202, DATE '2026-02-11', 90);
--INSERT INTO ENROLLMENT VALUES (303, 103, 203, DATE '2026-02-12', 78);
--INSERT INTO ENROLLMENT VALUES (304, 104, 204, DATE '2026-02-13', 88);
--INSERT INTO ENROLLMENT VALUES (305, 105, 205, DATE '2026-02-14', 92);
--INSERT INTO ENROLLMENT VALUES (306, 106, 201, DATE '2026-02-15', 75);
--INSERT INTO ENROLLMENT VALUES (307, 107, 202, DATE '2026-02-16', 80);
--INSERT INTO ENROLLMENT VALUES (308, 108, 203, DATE '2026-02-17', 95);
--INSERT INTO ENROLLMENT VALUES (309, 109, 204, DATE '2026-02-18', 82);
--INSERT INTO ENROLLMENT VALUES (310, 110, 205, DATE '2026-02-19', 89);
--INSERT INTO ENROLLMENT VALUES (311, 101, 202, DATE '2026-02-20', 87);
--INSERT INTO ENROLLMENT VALUES (312, 102, 203, DATE '2026-02-21', 91);
--INSERT INTO ENROLLMENT VALUES (313, 103, 204, DATE '2026-02-22', 76);
--INSERT INTO ENROLLMENT VALUES (314, 104, 205, DATE '2026-02-23', 84);
--INSERT INTO ENROLLMENT VALUES (315, 105, 201, DATE '2026-02-24', 93);


--10. Increase fees by 10% for Dept 1
--UPDATE STUDENT SET Fees = Fees * 1.10 WHERE Dept_ID = 1;


--11. Delete enrollments of Student ID 101
--DELETE FROM ENROLLMENT WHERE Student_ID = 101;



--SELECT * FROM DEPARTMENT;
--SELECT * FROM STUDENT;
--SELECT * FROM COURSE;
--SELECT * FROM ENROLLMENT;




















-- Section C

-- 12. Display students with fees above 30000
--SELECT * FROM STUDENT WHERE Fees > 30000;

-- 13. Display students whose names start with A
--SELECT * FROM STUDENT WHERE Student_Name LIKE 'A%';

-- 14. Display students admitted between two dates
--SELECT * FROM STUDENT WHERE Admission_Date BETWEEN DATE '2026-01-01' AND DATE '2026-12-31';

-- 15. Display students from departments 10,20,or 30
--SELECT * FROM STUDENT WHERE Dept_ID IN (10,20,30);

-- 16. Display students whose fees are outside the range
--SELECT * FROM STUDENT WHERE Fees NOT BETWEEN 20000 AND 50000;

-- 17 Display students whose names contain a
--SELECT * FROM STUDENT WHERE Student_Name LIKE '%a%';

-- 18. Display students who have not enrolled
--SELECT * FROM STUDENT S WHERE NOT EXISTS (SELECT 1 FROM ENROLLMENT E WHERE E.Student_ID = S.Student_ID);

-- 19. Count students in each department
--SELECT Dept_ID,COUNT(*) AS Total_Students FROM STUDENT GROUP BY Dept_ID;

-- 20. Calculate average fees department-wise
--SELECT Dept_ID,AVG(Fees) AS Average_Fees FROM STUDENT GROUP BY Dept_ID;

-- 21. Display departments with more than 3 students
--SELECT Dept_ID,COUNT(*) AS Total_Students FROM STUDENT GROUP BY Dept_ID HAVING COUNT(*) > 3;

-- 22. Display highest,lowest,and average course fees
--SELECT MAX(Course_Fee) AS Highest_Fee,MIN(Course_Fee) AS Lowest_Fee,AVG(Course_Fee) AS Average_Fee FROM COURSE;

-- 23. Display student names along with their department names using INNER JOIN.
--SELECT S.Student_Name,D.Dept_Name FROM STUDENT S INNER JOIN DEPARTMENT D ON S.Dept_ID = D.Dept_ID;

-- 24. Display all departments, including departments that do not have students, using LEFT JOIN.
--SELECT D.Dept_Name,S.Student_Name FROM DEPARTMENT D LEFT JOIN STUDENT S ON D.Dept_ID = S.Dept_ID;

-- 25. Display student names, course names, and enrollment dates.
--SELECT S.Student_Name,C.Course_Name,E.Enrollment_Date FROM ENROLLMENT E INNER JOIN STUDENT S ON E.Student_ID = S.Student_ID INNER JOIN COURSE C ON E.Course_ID = C.Course_ID;

-- 26. Display students who scored more than 80 marks in any course.
--SELECT DISTINCT S.Student_Name FROM STUDENT S INNER JOIN ENROLLMENT E ON S.Student_ID = E.Student_ID WHERE E.Marks > 80;

-- 27. Display students whose fees are greater than the average fees of all students.
--SELECT Student_Name,Fees FROM STUDENT WHERE Fees > (SELECT AVG(Fees) FROM STUDENT);

-- 28. Display the department that has the maximum number of students.
--SELECT D.Dept_Name,COUNT(S.Student_ID) AS Total_Students FROM DEPARTMENT D INNER JOIN STUDENT S ON D.Dept_ID = S.Dept_ID GROUP BY D.Dept_ID,D.Dept_Name HAVING COUNT(S.Student_ID) = (SELECT MAX(COUNT(*)) FROM STUDENT GROUP BY Dept_ID);

-- 29. Display students who enrolled in the same course as a particular student using a subquery.
--SELECT DISTINCT S.Student_Name FROM STUDENT S INNER JOIN ENROLLMENT E ON S.Student_ID = E.Student_ID WHERE E.Course_ID IN (SELECT Course_ID FROM ENROLLMENT WHERE Student_ID = 102) AND S.Student_ID <> 102;

-- 30. Display courses whose course fee is greater than the average course fee.
--SELECT Course_Name,Course_Fee FROM COURSE WHERE Course_Fee > (SELECT AVG(Course_Fee) FROM COURSE);







--Section E

-- Create the EMPLOYEE table.
--CREATE TABLE EMPLOYEE (Emp_ID NUMBER PRIMARY KEY,Emp_Name VARCHAR2(50),Department VARCHAR2(30),Salary NUMBER(10,2));

-- Insert the remaining employee records.
--INSERT INTO EMPLOYEE VALUES (1,'Arun','IT',50000);
--INSERT INTO EMPLOYEE VALUES (2,'Bina','HR',35000);
--INSERT INTO EMPLOYEE VALUES (3,'Charan','IT',60000);
--INSERT INTO EMPLOYEE VALUES (4,'Divya','HR',40000);
--INSERT INTO EMPLOYEE VALUES (5,'Eshan','Sales',30000);
--INSERT INTO EMPLOYEE VALUES (6,'Farah','Sales',45000);


-- 4(a). Find the total salary of all employees.
--SELECT SUM(Salary) AS Total_Salary FROM EMPLOYEE;

-- 4(b). Find the average salary of employees.
--SELECT AVG(Salary) AS Average_Salary FROM EMPLOYEE;

-- 4(c). Find the maximum and minimum salary.
--SELECT MAX(Salary) AS Maximum_Salary,MIN(Salary) AS Minimum_Salary FROM EMPLOYEE;





--Section F

-- Create the STUDENT_2025 table.
--CREATE TABLE STUDENT_2025 (Student_ID NUMBER PRIMARY KEY,Student_Name VARCHAR2(50));

-- Create the STUDENT_2026 table.
--CREATE TABLE STUDENT_2026 (Student_ID NUMBER PRIMARY KEY,Student_Name VARCHAR2(50));

--INSERT INTO STUDENT_2025 VALUES (101,'Anu');
--INSERT INTO STUDENT_2025 VALUES (102,'Ravi');
--INSERT INTO STUDENT_2025 VALUES (103,'Priya');
--INSERT INTO STUDENT_2025 VALUES (104,'Kiran');
--INSERT INTO STUDENT_2026 VALUES (103,'Priya');
--INSERT INTO STUDENT_2026 VALUES (104,'Kiran');
--INSERT INTO STUDENT_2026 VALUES (105,'Sneha');
--INSERT INTO STUDENT_2026 VALUES (106,'Rahul');



-- 5(a). UNION – Display all students from both tables without duplicates.
SELECT Student_ID,Student_Name FROM STUDENT_2025 UNION SELECT Student_ID,Student_Name FROM STUDENT_2026;

-- 5(b). UNION ALL – Display all records including duplicates.
SELECT Student_ID,Student_Name FROM STUDENT_2025 UNION ALL SELECT Student_ID,Student_Name FROM STUDENT_2026;

-- 5(c). INTERSECT – Display students common to both tables.
SELECT Student_ID,Student_Name FROM STUDENT_2025 INTERSECT SELECT Student_ID,Student_Name FROM STUDENT_2026;

-- 5(d). MINUS – Display students present in STUDENT_2025 but not in STUDENT_2026.
SELECT Student_ID,Student_Name FROM STUDENT_2025 MINUS SELECT Student_ID,Student_Name FROM STUDENT_2026;

-- 5(e). MINUS – Display students present in STUDENT_2026 but not in STUDENT_2025.
SELECT Student_ID,Student_Name FROM STUDENT_2026 MINUS SELECT Student_ID,Student_Name FROM STUDENT_2025;