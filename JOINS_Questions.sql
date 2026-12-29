/* =====================================================================
   09. JOINS
   INNER JOIN, LEFT JOIN, FULL OUTER JOIN, CROSS JOIN, self join
   Use short table aliases (s, t, d) and put the alias in front of every column.
   Class questions : 12 (Simple, Medium, Complex)
   Homework        : 25 (5 Simple, 10 Medium, 10 Complex)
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

-- Q1. [Simple] Show each student's FirstName, LastName and the name of their department (DeptName).
--     Tables: Departments, Students

select Firstname,lastname,DeptName from Students S Inner Join departments D
on S.DeptId =5 and D.Deptid =5

-- Q2. [Simple] Show each teacher's FirstName, Designation and department code (DeptCode) using INNER JOIN.
--     There are 23 teachers. Why do only 21 appear?
--     Tables: Departments, Teachers

select firstname,designation,deptcode from Departments D inner join Teachers T
on d.DeptId = T.DeptId 


-- Q3. [Simple] Show the FirstName and LastName of the students in the Mechanical Engineering department.
--     Filter by the department NAME, not by DeptId.
--     Tables: Departments, Students

Select s.firstname, s.lastname,d.DeptName from Departments D inner join Students S
on d.Deptid = 5 and  s.DeptId = 5

Select s.firstname, s.lastname,d.DeptName from Departments D inner join Students S
on d.Deptid = s.DeptId 
WHERE d.DeptName = 'Mechanical Engineering'

-- Q4. [Simple] Show every student's FirstName and their mentor's first name (in a column called MentorName).
--     Students who don't have a mentor yet must still appear.
--     Tables: Students, Teachers

select * from Students s left join Teachers T 
on s.MentorId = t.TeacherId
where t.TeacherId is null


-- Q5. [Medium] Show each student's FirstName, DeptCode and their mentor's first name (MentorName),
--     using INNER JOIN for both joins. How many rows do you get, and who is missing compared with Q4?
--     Tables: Departments, Students, Teachers

select s.FirstName, d.DeptCode,t.firstname from Students S inner join Teachers t
on s.MentorId = t.TeacherId
inner join Departments D on d.DeptId = s.deptid

-- Q6. [Medium] Which departments don't have any students yet? Show DeptCode and DeptName.
--     Tables: Departments, Students

select deptcode,deptname from Departments D left join Students S 
on d.DeptId = s.DeptId
where s.DeptId is null

-- Q7. [Medium] Which teachers are not mentoring any student? Show their FirstName and Designation.
--     Tables: Students, Teachers

select t.firstname,t.designation from Teachers t left join Students s 
on s.MentorId = t.TeacherId
where s.StudentId is null


-- Q8. [Medium] How many students are there in each department? Show the department NAME (DeptName)
--     and StudentCount, biggest department first.
--     Tables: Departments, Students
select d.deptname,count(s.DeptId) as studentcount from Departments D left join Students s
on d.DeptId= s.DeptId
group by d.DeptName
order by studentcount desc

-- Q9. [Complex] Show the number of students in EVERY department (DeptCode and StudentCount), including departments
--     that have no students, which must show 0. Why must you use COUNT(s.StudentId) and not COUNT(*)?
--     Tables: Departments, Students

select d.deptcode, count(s.StudentId) as studentcount from  Departments d left join Students s
on d.DeptId = s.DeptId
group by d.DeptCode
order by studentcount


-- Q10. [Complex] For every department, list its Active students (DeptCode, FirstName). Departments with no Active
--      students must still appear. First put Status = 'Active' in the WHERE clause, then move it into the
--      ON clause. Which version is correct, and why does the other one lose departments?
--      Tables: Departments, Students

select s.firstname,d.deptcode from Departments d left join Students s 
on s.DeptId= d.deptid
and status = 'active'


-- Q11. [Complex] Show all teachers and all departments in one result: teacher FirstName and DeptCode.
--      Include teachers who have no department AND departments that have no teacher .
--      Which rows have NULLs, and why?
--      Tables: Departments, Teachers

select t.firstname, d.deptcode from Departments d inner join Teachers t
on d.DeptId = t.DeptId
where t.DeptId is null
union all
select t.firstname, d.deptcode from Departments d left join Teachers t
on d.DeptId = t.DeptId
where t.DeptId is null

select t.firstname, d.deptcode from Teachers t left join Departments d
on  t.DeptId = d.DeptId
where t.DeptId is null


-- Q12. [Complex] The sports committee is planning an inter-department cricket league where every department plays
--      every other department exactly once. List all the matches as Team1 and Team2 (DeptCode).
--      How many matches are there? (Hint: CROSS JOIN the Departments table with itself.)
--      Table: Departments

select d1.deptcode as team1,d2.deptcode as team2 from Departments d1 cross join Departments d2
where d1.DeptId < d2.DeptId
order by d1.DeptId,d2.DeptId


/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show each teacher's FirstName, LastName and the name of their department (DeptName).
--      Tables: Departments, Teachers

 select t.firstname,t.lastname ,d.deptname from Departments d inner join Teachers t 
 on d.DeptId = t.DeptId

-- HW2. [Simple] Show each student's StudentId, FirstName and department code (DeptCode).
--      Tables: Departments, Students

select s.studentid,s.firstname,d.deptcode from Departments d inner join Students s
on d.DeptId= s.DeptId

-- HW3. [Simple] Show the FirstName and LastName of the students in the Civil Engineering department.
--      Filter by the department name.
--      Tables: Departments, Students

select s.firstname,s.lastname from Departments d inner join Students s
on d.DeptId= s.DeptId
where DeptName = 'civil engineering'

-- HW4. [Simple] Show the FirstName and DeptCode of the teachers whose department is in Block A.
--      Tables: Departments, Teachers

select t.firstname,d.deptcode from Departments d inner join Teachers t 
on d.DeptId = t.DeptId
where block = 'A'

-- HW5. [Simple] Show every teacher's FirstName and DeptCode, including the teachers who don't belong to a department.
--      Tables: Departments, Teachers

select t.firstname,d.deptcode from Departments d left join Teachers t
on d.DeptId = t.DeptId

-- HW6. [Medium] Mentors are following up with Inactive students. Show each Inactive student's FirstName and
--      their mentor's email (MentorEmail). Only students who have a mentor.
--      Tables: Students, Teachers

select s.firstname,t.email as MentorEmail from Students s inner join Teachers t 
on s.MentorId = t.TeacherId
where status = 'inactive'

-- HW7. [Medium] Show the students whose mentor is an Assistant Professor: student FirstName and mentor FirstName
--      (MentorName).
--      Tables: Students, Teachers

select s.firstname,t.firstname as MentorName from Students s inner join Teachers t
on s.MentorId = t.TeacherId
where Designation = 'assistant professor'

-- HW8. [Medium] find the students who have no mentor.
--      Show their FirstName and AdmissionYear.
--      Tables: Students, Teachers


select s.firstname,s.AdmissionYear from Students s left join Teachers t
on s.MentorId = t.TeacherId
where s.MentorId is null

-- HW9. [Medium] Show each student's FirstName and DeptName, sorted by DeptName and then FirstName.
--      Tables: Departments, Students

select s.firstname, d.deptname from Departments d inner join Students s
on d.DeptId = s.DeptId
order by d.DeptName asc,s.firstname asc


-- HW10. [Medium] How many teachers does each department have? Show DeptName and TeacherCount
--       (only departments that have teachers).
--       Tables: Departments, Teachers

select d.deptname, count(t.teacherid) as teachercount from departments d inner join teachers t
on d.deptid = t.DeptId
group by d.DeptName,d.DeptId
order by d.DeptId

-- HW11. [Medium] Show the average CGPA of each department by name (DeptName and AvgCGPA), best first.
--       Tables: Departments, Students

select avg(s.cgpa) as averagecgpa,d.deptname from Departments d inner join Students s
on d.DeptId = s.DeptId
group by d.DeptId,d.DeptName
order by averageCgpa desc

-- HW12. [Medium] Show the female students whose department is in Block B: FirstName and DeptName.
--       Tables: Departments, Students

select s.firstname, d.deptname from Departments d inner join Students s
on d.DeptId = s.DeptId
where s.Gender = 'F' and d.Block = 'B'


-- HW13. [Medium] Show each teacher's FirstName, Designation and the Block of their department, sorted by Block.
--       Tables: Departments, Teachers

select t.firstname,t.designation, d.block from Departments d inner join Teachers t
on d.DeptId = t.DeptId
order by Block 

-- HW14. [Medium] How many students does each teacher mentor? Show the teacher's FirstName and MentorCount,
--       including teachers who mentor nobody (they should show 0), most first.
--       Tables: Students, Teachers

select t.firstname ,count(s.StudentId) as MentorCount from Teachers t left join Students s
on t.TeacherId = s.MentorId 
group by t.TeacherId,T.FirstName
order by MentorCount desc


-- HW15. [Medium] For AIML students (DeptCode 'AIML'), show the student's FirstName, the DeptName and the mentor's
--       FirstName (MentorName). Use three tables.
--       Tables: Departments, Students, Teachers

select s.firstname,d.deptname ,t.firstname as MentorName from Departments d inner join Students s
on d.DeptId = s.DeptId
inner join Teachers t
on s.MentorId = t.TeacherId
where DeptCode = 'AIML'


-- HW16. [Complex] Show the number of teachers in EVERY department (DeptCode and TeacherCount), including
--       departments with no teachers, which must show 0.
--       Tables: Departments, Teachers

select  d.deptcode, count(t.teacherid)as teachercount from Departments d left join teachers t
on d.DeptId= t.deptid
group by DeptCode

-- HW17. [Complex] Show each teacher's full name (TeacherName) and the full name of the person they report to
--       (ReportsToName). The Principal reports to nobody but must still appear.
--       (Hint: join the Teachers table to itself.)
--       Table: Teachers


SELECT t.FirstName + ' ' + t.LastName AS TeacherName,m.FirstName + ' ' + m.LastName AS ReportsToName
FROM Teachers t LEFT JOIN Teachers m
ON t.ReportsTo = m.TeacherId


-- HW18. [Complex] For each teacher who has people reporting to them, show their FirstName and how many people
--       report to them (ReporteeCount), most first.
--       Table: Teachers

SELECT t1.FirstName, COUNT(t2.TeacherId) AS ReporteeCount
FROM Teachers t1 INNER JOIN Teachers t2
ON t1.TeacherId = t2.ReportsTo
GROUP BY t1.TeacherId, t1.FirstName
ORDER BY ReporteeCount DESC

-- HW19. [Complex] Which departments, by name, have more than 25 students? Show DeptName and StudentCount.
--       Tables: Departments, Students

select d.DeptName,count(s.studentid) as studentcount from Departments d inner join Students s
on d.DeptId =s.DeptId
group by d.deptname
having count(s.StudentId) > 25 

-- HW20. [Complex] Which mentors look after 2 or more Inactive students? Show the mentor's FirstName and
--       InactiveCount, most first.
--       Tables: Students, Teachers

select t.firstname,count(s.StudentId) as inactivecount from Teachers t left join Students s
on t.TeacherId =s.MentorId
where s.status = 'inactive'
group by t.TeacherId,t.FirstName
having count(s.studentid) >= 2
order by inactivecount desc

-- HW21. [Complex] Show the top 5 students by CGPA with their DeptName and their mentor's FirstName (MentorName).
--       If two students have the same CGPA, show the lower StudentId first.
--       Tables: Departments, Students, Teachers



-- HW22. [Complex] Show how many first-year students (AdmissionYear 2026) each department has (DeptCode and
--       FirstYears), including departments with 0. Where must the 2026 condition go, and why?
--       Tables: Departments, Students


-- HW23. [Complex] For each department that has teachers, show the DeptName and the teachers' first names in one
--       line, A to Z (TeacherNames).
--       Tables: Departments, Teachers


-- HW24. [Complex] Which teachers work in a department that has no students? Show the teacher's FirstName and DeptCode.
--       Tables: Departments, Students, Teachers


-- HW25. [Complex] Show the students whose mentor lives in the same city as the student: student FirstName,
--       mentor FirstName (MentorName) and the City. (Hint: the ON clause can have two conditions.)
--       Tables: Students, Teachers
