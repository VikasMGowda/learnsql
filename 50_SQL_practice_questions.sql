
USE learningsql;
GO

select * from Students

select * from Teachers

select * from Departments
-- =====================================================
-- SQL PRACTICE QUESTIONS
-- Total Questions: 50
-- Difficulty: Intermediate to Advanced
-- =====================================================


-- QUESTION 1
-- Which teachers earn more than the average salary
-- of teachers with the same designation?

select t.TeacherId,t.FirstName,t.Salary,t.designation from Teachers as T
where Salary > (select AVG(salary) as averagesalary from Teachers
where Designation =t.Designation)
order by Salary,Designation desc

-- QUESTION 2
-- Show all departments and the names of their students.
-- Departments that have no students must also appear.

select 

-- QUESTION 3
-- What is the second-highest salary paid to a teacher?
-- Show only the amount.


-- QUESTION 4
-- Which students have a CGPA higher than the
-- college average?


-- QUESTION 5
-- For each teacher, show their name and how many teachers
-- in the same department earn more than they do.
-- Show 0 when nobody does.


-- QUESTION 6
-- Which cities are home to more than 10 students?


-- QUESTION 7
-- In every department, who earns the most?
-- If teachers tie, show all of them.


-- QUESTION 8
-- Show every teacher's name and the name of the person
-- they report to. Teachers who report to nobody
-- must also appear.


-- QUESTION 9
-- Which students paid more fees than every student
-- in department 2?


-- QUESTION 10
-- How many students are studying in each DeptId?

select deptid,count(studentid) as Noofstudents  from Students
group by DeptId

-- QUESTION 11
-- Which teachers do not mentor any student?


-- QUESTION 12
-- Divide the students who have a CGPA into four groups
-- of nearly equal size, with the best students in group 1.
-- Show each student's group number.


-- QUESTION 13
-- Which departments have an average CGPA above 7.5?


-- QUESTION 14
-- Show every pair of teachers who live in the same city.
-- Each pair must appear only once, and a teacher must
-- not be paired with themselves.


-- QUESTION 15
-- Show each student's name, their mentor's name and the
-- block their department is in.
-- Leave out students who have no mentor.


-- QUESTION 16
-- In every admission year, which students paid the
-- lowest fees? If students tie, show all of them.


-- QUESTION 17
-- Who is the youngest student in the college?
-- If several share that date of birth, show all of them.


-- QUESTION 18
-- For every DeptId, show the number of male students
-- and the number of female students.

SELECT DeptId,
       SUM(CASE WHEN Gender = 'M' THEN 1 ELSE 0 END) AS MaleStudents,
       SUM(CASE WHEN Gender = 'F' THEN 1 ELSE 0 END) AS FemaleStudents
FROM Students
GROUP BY DeptId
ORDER BY DeptId


-- QUESTION 19
-- Which teachers joined the college before teacher 110 did?

select 

-- QUESTION 20
-- Which states have students from at least 3 different cities?


-- QUESTION 21
-- Which students have a mentor with less than 5 years
-- of experience?
-- Show the student's name, the mentor's name and
-- the mentor's experience.



-- QUESTION 22
-- Show every student's full name and the name of the
-- department they study in.

select s.firstname+' '+s.lastname as fullname,d.deptname from Students s inner join Departments d
on
d.deptid= s.deptid



-- QUESTION 23
-- In which departments does no student have a backlog?
-- A department without students also counts.


-- QUESTION 24
-- For every department, show only the teacher who joined
-- most recently.
-- Show exactly one teacher per department.
-- If two joined on the same day, choose the lower TeacherId.


-- QUESTION 25
-- Which MentorIds are looking after more than 5 students,
-- and how many students does each one have?


-- QUESTION 26
-- Which students live in the same city as their mentor?
-- Show both names and the city.


-- QUESTION 27
-- Show the average salary of each designation, highest
-- average first, considering only teachers with at least
-- 5 years of experience.
-- Which designations have an average salary above 80,000?


-- QUESTION 28
-- Show the details of students whose department was
-- established before the year 2000.
-- Do not show any department details.


-- QUESTION 29
-- Which DeptIds have at least 3 active students
-- with one or more backlogs?


-- QUESTION 30
-- Which last names are shared by more than one student,
-- and how many students have each of them?


-- QUESTION 31
-- Which teachers work in a department where at least
-- one student has a CGPA above 9?
-- Show each teacher only once.


-- QUESTION 32
-- Show each teacher's name, their salary, the average
-- salary of their department, and the difference
-- between the two.


-- QUESTION 33
-- Show the number of students admitted in each admission
-- year, the number admitted in the previous admission year,
-- and the change between them.


-- QUESTION 34
-- Who is the highest-paid teacher in the college?
-- If several earn the same amount, show all of them.


-- QUESTION 35
-- Which students have a CGPA higher than the average
-- of their own department?


-- QUESTION 36
-- For every city, find the student with the best CGPA.
-- If students tie, show all of them.


-- QUESTION 37
-- Show all the students who study in the same department
-- as student 1001.
-- Do not show student 1001.


-- QUESTION 38
-- For each admission year, show the number of students
-- admitted and the number of students admitted in
-- the previous admission year.


-- QUESTION 39
-- Make one list of all teachers and all departments,
-- matched where possible.
-- Teachers with no department and departments with
-- no teachers must both appear.


-- QUESTION 40
-- For every student, show the fees they paid and what
-- percentage that is of the total fees paid by
-- their department.


-- QUESTION 41
-- Which teachers mentor at least one student whose
-- CGPA is below 6?
-- Show each teacher only once.


-- QUESTION 42
-- List the teachers from the earliest to the latest
-- joining date.
-- If two joined on the same day, the lower TeacherId
-- comes first.
-- Beside each teacher, show the total salary of everyone
-- who had joined up to that point, including that teacher.


-- QUESTION 43
-- In every department, find the students who hold
-- the three highest CGPA values.
-- If students share a CGPA, show all of them.


-- QUESTION 44
-- Which department has the most students?
-- Show its name.
-- If departments tie, show all of them.


-- QUESTION 45
-- Which students are the only student their mentor
-- looks after?


-- QUESTION 46
-- For each teacher, show their joining date, the date
-- the teacher just before them joined, and the number
-- of days between the two.


-- QUESTION 47
-- Which DeptIds have an average CGPA above 7.5?


-- QUESTION 48
-- Some students in the same department have the same
-- first name and last name.
-- For each such set, leave out the student with the
-- lowest StudentId and list all the others.


-- QUESTION 49
-- Which departments have every teacher earning more
-- than 60,000?
-- Leave out departments that have no teachers.


-- QUESTION 50
-- How much did the college collect in fees from each
-- admission year?
-- Show the largest amount first.


-- =====================================================
-- END OF SQL PRACTICE QUESTIONS
-- =====================================================
