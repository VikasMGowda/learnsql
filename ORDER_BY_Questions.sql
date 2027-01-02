/* =====================================================================
   04. ORDER BY
   Sort with ASC (default) / DESC, by one or more columns, by an alias, by a column not shown
   Class questions : 10 (Simple, Medium, Complex)
   Homework        : 20 (5 Simple, 10 Medium, 5 Complex)
   Write your query below each question.
   ===================================================================== */

USE learningsql;
GO

select * from Students

select * from Departments

select * from Teachers
/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] Show all departments in alphabetical order of DeptName. Show DeptCode and DeptName.
--     Table: Departments
select deptcode,deptname from Departments order by DeptName


-- Q2. [Simple] Show the teachers from the highest salary to the lowest. Show FirstName, Designation and Salary.
--     Table: Teachers

select firstname,designation,salary from Teachers order by salary desc

-- Q3. [Simple] Show the students from Hubballi in alphabetical order of FirstName.
--     Show FirstName and LastName.
--     Table: Students

select firstname,lastname from Students where city ='hubballi' order by FirstName asc

-- Q4. [Simple] Show the teachers by JoiningDate, the earliest first. Show FirstName and JoiningDate.
--     Table: Teachers
select firstname,joiningdate from teachers order by JoiningDate

-- Q5. [Medium] Show the students by department (DeptId), and inside each department by CGPA, highest first.
--     Show DeptId, FirstName and CGPA.
--     Table: Students

select deptid,firstname,cgpa from Students order by cgpa desc

-- Q6. [Medium] Show the Active students of the 2025 batch sorted by LastName, then FirstName.
--     Table: Students

select firstname,lastname from Students where status = 'Active' order by lastname asc

-- Q7. [Medium] Show the teachers sorted by Designation A to Z, and inside each designation by
--     ExperienceYears, highest first. Show Designation, FirstName and ExperienceYears.
--     Table: Teachers

select designation,firstname,experienceyears from Teachers order by Designation asc

-- Q8. [Complex] Show each teacher's FirstName and yearly salary (Salary x 12) in a column called AnnualSalary,
--     sorted by AnnualSalary, highest first. Use the alias in ORDER BY.
--     Table: Teachers
select firstname,salary*12 as annualsalary from teachers order by annualsalary desc


-- Q9. [Complex] Sort all students by CGPA, lowest first. Why do the first-year students appear at the top?
--     Then change the query so that only students who have a CGPA are shown.
--     Table: Students

SELECT FirstName, CGPA FROM Students ORDER BY CGPA ASC

SELECT FirstName, CGPA FROM Students WHERE CGPA IS NOT NULL ORDER BY CGPA ASC


-- Q10. [Complex] Show only FirstName, LastName and City of students, sorted by State A to Z, then City A to Z,
--      then CGPA highest first. (State and CGPA are used for sorting but not shown.)
--      Table: Students

select firstname,lastname,city from Students order by state asc,city asc,CGPA desc

/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show the students sorted by LastName, A to Z. Show LastName and FirstName.
--      Table: Students

select FirstName,lastname from Students order by LastName asc

-- HW2. [Simple] Show the teachers sorted by ExperienceYears, highest first. Show FirstName and ExperienceYears.
--      Table: Teachers

select firstname,experienceyears from Teachers order by ExperienceYears desc

-- HW3. [Simple] Show the departments sorted by EstablishedYear, the oldest first. Show DeptCode and EstablishedYear.
--      Table: Departments

select deptcode,EstablishedYear from Departments order by EstablishedYear asc

-- HW4. [Simple] Show the Inactive students sorted by FirstName. Show FirstName, LastName and Status.
--      Table: Students

select FirstName, LastName,status from Students where status ='inactive' order by FirstName 

-- HW5. [Simple] Show the students from Belagavi sorted by CGPA, highest first. Show FirstName and CGPA.
--      Table: Students

select FirstName,CGPA from Students where city ='belagavi' order by CGPA desc

-- HW6. [Medium] Show the students sorted by City, then FirstName. Show City and FirstName.
--      Table: Students

select firstname,city from Students order by City ,FirstName

-- HW7. [Medium] Show the teachers sorted by DeptId, then Salary, highest first. Show DeptId, FirstName and Salary.
--      Table: Teachers

select deptid,firstname,Salary from Teachers order by DeptId asc,Salary desc

-- HW8. [Medium] Show the students sorted by AdmissionYear, newest batch first, then by StudentId.
--      Show StudentId, FirstName and AdmissionYear.
--      Table: Students

select studentid,firstname,admissionyear from Students order by AdmissionYear desc

-- HW9. [Medium] Show the female students from Bengaluru sorted by CGPA, highest first. Show FirstName and CGPA.
--      Table: Students

SELECT FirstName,CGPA FROM Students WHERE Gender = 'female' AND City = 'Bengaluru' ORDER BY CGPA DESC

-- HW10. [Medium] Show the students who have backlogs, sorted by Backlogs (most first), then CGPA (lowest first).
--       Show FirstName, Backlogs and CGPA.
--       Table: Students

select firstname,backlogs,cgpa from Students order by Backlogs desc, CGPA asc

-- HW11. [Medium] Show each teacher's full name in a column called TeacherName, sorted by TeacherName.
--       Use the alias in ORDER BY.
--       Table: Teachers

select firstname+''+lastname as teacherfullname from Teachers order by teacherfullname asc

-- HW12. [Medium] Show the students sorted by AdmissionType, then FeesPaid, highest first.
--       Show AdmissionType, FirstName and FeesPaid.
--       Table: Students

select firstname,admissiontype,feespaid from students 
order by admissiontype asc, feespaid desc


-- HW13. [Medium] Show the teachers who joined after 2010, sorted by JoiningDate, newest first.
--       Show FirstName and JoiningDate.
--       Table: Teachers


-- HW14. [Medium] Show the departments sorted by Block, then DeptCode. Show Block and DeptCode.
--       Table: Departments


-- HW15. [Medium] Show the ISE students (DeptId 2) sorted by Gender, then FirstName. Show Gender and FirstName.
--       Table: Students


-- HW16. [Complex] Show each teacher's FirstName, Salary, and the salary after a 10% raise in a column called
--       NewSalary, sorted by NewSalary, highest first.
--       Table: Teachers


-- HW17. [Complex] Show the students from outside Karnataka sorted by State A to Z, then CGPA highest first,
--       then FirstName A to Z. Show State, FirstName and CGPA.
--       Table: Students


-- HW18. [Complex] Show only FirstName and City of students, sorted by DateOfBirth, the youngest first.
--       (DateOfBirth is used for sorting but not shown.)
--       Table: Students


-- HW19. [Complex] Show each student's FirstName, LastName and GraduationYear (AdmissionYear + 4),
--       sorted by GraduationYear, then LastName.
--       Table: Students


-- HW20. [Complex] Sort all students by CGPA, highest first. Where do the first-year students (no CGPA) appear now?
--       Compare with the lowest-first order. Show FirstName and CGPA.
--       Table: Students
