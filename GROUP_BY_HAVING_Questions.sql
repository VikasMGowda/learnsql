/* =====================================================================
   08. GROUP BY and HAVING
   GROUP BY = one result row per group. HAVING = filter groups (WHERE filters rows).
   Every column in SELECT must be in GROUP BY or inside an aggregate.
   Class questions : 10 (Medium, Complex)
   Homework        : 25 (5 Simple, 10 Medium, 10 Complex)
   Write your query below each question.
   ===================================================================== */

USE learningsql;
GO

select * from Students

select * from Teachers

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Medium] How many students come from each city? Show City and the number of students in a column
--     called StudentCount, with the biggest city first.
--     Table: Students

select city, count(*)studentcount from Students 
group by City
order by studentcount desc


-- Q2. [Medium] How many students are there in each department? Show DeptId and StudentCount, sorted by DeptId.
--     Table: Students

select deptid,count(*) as studentcount from Students
group by DeptId
order by DeptId
  
-- Q3. [Medium] The accounts office wants the total fees collected for each admission type (CET, COMEDK,
--     Management). Show AdmissionType and TotalFees, highest first.
--     Table: Students

select admissionType, sum(feespaid) as totalfees  from students
where AdmissionType in('CET', 'COMEDK','Management')  
group by AdmissionType
order by totalfees desc


-- Q4. [Medium] For each teacher designation, show how many teachers have it and the highest salary in it.
--     Show Designation, TeacherCount and HighestSalary.
--     Table: Teachers

select Designation,count(*) as teachercount,max(Salary)as highestsalary from Teachers 
group by Designation 
order by highestSalary desc

-- Q5. [Medium] Show the average CGPA of each batch (AdmissionYear), sorted by year.
--     Why is the average for the 2026 batch empty (NULL)?
--     Table: Students

select avg(cgpa)as averagecgpa, admissionyear from students 
group by AdmissionYear
order by admissionyear asc



-- Q6. [Complex] Which cities have more than 15 students? Show City and StudentCount, biggest first.
--     Table: Students

SELECT City,COUNT(*) AS StudentCount FROM Students
GROUP BY City
HAVING COUNT(*) > 15
ORDER BY StudentCount DESC


-- Q7. [Complex] Looking only at Active students, which departments have an average CGPA above 7.6?
--     Show DeptId, the number of Active students (ActiveStudents) and AvgCGPA, best first.
--     Which condition goes in WHERE and which in HAVING, and why?
--     Table: Students


-- Q8. [Complex] How many male and how many female students does each department have?
--     Show DeptId, Gender and StudentCount, sorted by DeptId and then Gender.
--     Table: Students


-- Q9. [Complex] For each department (DeptId), show the number of teachers (TeacherCount) and their first names
--     in one line, A to Z (TeacherNames). Why is there a group where DeptId is NULL?
--     Table: Teachers
select * from Teachers

SELECT DeptId, COUNT(*) AS TeacherCount,
STRING_AGG(FirstName, ', ')
WITHIN GROUP (ORDER BY FirstName ASC) AS TeacherNames FROM Teachers
GROUP BY DeptId
ORDER BY DeptId


-- Q10. [Complex] Run  SELECT City, FirstName, COUNT(*) FROM Students GROUP BY City  and read the error.
--      Why does it fail? Fix it so that each city shows the number of students and all their
--      first names in one line (column FirstNames).
--      Table: Students



/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] How many students come from each state? Show State and StudentCount.
--      Table: Students

select state,count(studentid) as studentcount from Students
group by State

-- HW2. [Simple] How many teachers hold each designation? Show Designation and TeacherCount.
--      Table: Teachers

select designation,count(teacherid) as teachercount from Teachers
group by Designation

-- HW3. [Simple] How many students are there in each batch (AdmissionYear)? Show AdmissionYear and StudentCount.
--      Table: Students

select AdmissionYear,count(studentid) as studentcount from Students
group by AdmissionYear

-- HW4. [Simple] How many departments are there in each Block? Show Block and DeptCount.
--      Table: Departments

select block,count(deptid) as deptcount from Departments
group by Block

-- HW5. [Simple] How many students are Active and how many are Inactive? Show Status and StudentCount.
--      Table: Students

select status,count(studentid)as studentcount from Students
group by status

-- HW6. [Medium] Show the average salary for each designation, highest average first.
--      Table: Teachers

select avg(salary)as averagesalary,designation from Teachers
group by Designation
order by averagesalary desc

-- HW7. [Medium] Show the total fees collected from each city, highest first.
--      Table: Students

select city,sum(feespaid) as totalfees from students
group by city 
order by totalfees desc

-- HW8. [Medium] Show the highest CGPA in each department (DeptId), sorted by DeptId.
--      Table: Students

select deptid,max(cgpa) as highestcgpa from students
group by DeptId
order by deptid asc

-- HW9. [Medium] How many students have 0, 1, 2, 3 and 4 backlogs? Show Backlogs and StudentCount, sorted by Backlogs.
--      Table: Students

select Backlogs,COUNt(studentid)as studentcount FROM Students
group by Backlogs
order by Backlogs asc

-- HW10. [Medium] Looking only at Inactive students, how many came through each admission type?
--       Table: Students

select 

-- HW11. [Medium] How many teachers live in each city? Show City and TeacherCount, most first.
--       Table: Teachers

select city,count(teacherid) as teachercount from teachers
group by city
having max(TeacherId)  > 1
order by teachercount desc


-- HW12. [Medium] Show the average CGPA of male students and of female students (group by Gender).
--       Table: Students

select gender,avg(cgpa)as averagecgpa from Students
group by Gender


-- HW13. [Medium] For each department (DeptId), show the earliest and the latest teacher JoiningDate,
--       in columns called FirstJoined and LastJoined.
--       Table: Teachers


-- HW14. [Medium] How many students does each mentor (MentorId) look after? Show MentorId and StudentCount,
--       most first. What does the row with MentorId NULL mean?
--       Table: Students


-- HW15. [Medium] How many students joined in each year through each admission type?
--       Show AdmissionYear, AdmissionType and StudentCount, sorted by year and then type.
--       Table: Students


-- HW16. [Complex] Which states have fewer than 10 students? Show State and StudentCount.
--       Table: Students


-- HW17. [Complex] Which designations have an average salary of more than 1,00,000? Show Designation and AvgSalary.
--       Table: Teachers


-- HW18. [Complex] Which departments (DeptId) have more than 25 students? Show DeptId and StudentCount, most first.
--       Table: Students


-- HW19. [Complex] Which mentors look after 10 or more students? Leave out students who have no mentor.
--       Show MentorId and StudentCount, most first.
--       Table: Students


-- HW20. [Complex] Looking only at Active students, which cities have at least 10 Active students AND an average
--       CGPA above 7.5? Show City, ActiveStudents and AvgCGPA.
--       Table: Students


-- HW21. [Complex] Show the 3 cities that paid the most fees in total. Show City and TotalFees.
--       Table: Students


-- HW22. [Complex] For each batch (AdmissionYear), show the number of students (StudentCount) and how many of them
--       have a CGPA (WithCGPA). Explain the numbers for the 2026 batch.
--       Table: Students


-- HW23. [Complex] For each designation, show the number of teachers and their first names in one line, highest-paid
--       first. If two earn the same, put them in alphabetical order. Name the columns TeacherCount and Teachers.
--       Table: Teachers


-- HW24. [Complex] For each department (DeptId), show the gap between the highest and the lowest CGPA (CGPAGap).
--       Show only departments where the gap is more than 3.5.
--       Table: Students


-- HW25. [Complex] Which cities have students from all three admission types (CET, COMEDK and Management)?
--       Show City and the number of different admission types. (Hint: COUNT(DISTINCT ...).)
--       Table: Students
