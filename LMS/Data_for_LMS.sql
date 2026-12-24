use lms
go

INSERT INTO Students
(Name, EmailId, MobileNo, CreatedDate, Status)
VALUES
('Vikas Gowda', 'vikas@gmail.com', '9876543210', '2024-10-01', 'Active'),
('Rahul Sharma', 'rahul@gmail.com', '9876543211', '2024-10-02', 'Active'),
('Priya Reddy', 'priya@gmail.com', '9876543212', '2024-10-03', 'Active'),
('Arjun Kumar', 'arjun@gmail.com', '9876543213', '2024-10-04', 'Active'),
('Sneha Patel', 'sneha@gmail.com', '9876543214', '2024-10-05', 'Inactive'),
('Kiran Rao', 'kiran@gmail.com', '9876543215', '2024-10-06', 'Active'),
('Ananya Singh', 'ananya@gmail.com', '9876543216', '2024-10-07', 'Active'),
('Rohit Verma', 'rohit@gmail.com', '9876543217', '2024-10-08', 'Inactive'),
('Meghana R', 'meghana@gmail.com', '9876543218', '2024-10-09', 'Active'),
('Sanjay Bhat', 'sanjay@gmail.com', '9876543219', '2024-10-10', 'Active');

INSERT INTO Courses
(Name, Description, Category, Price, DurationWeeks,
 Level, Mode, Status, CreatedDate, ModifiedDate)
VALUES
('DBMS & SQL', 'DBMS and SQL Fundamentals', 'Database', 6999, 10, 'Intermediate', 'Offline', 'Active', '2024-10-07', NULL),
('C Programming', 'C Programming Basics', 'Programming', 6999, 10, 'Beginner', 'Online', 'Active', '2024-10-01', NULL),
('C# .NET', 'C Sharp Development', 'Programming', 5999, 10, 'Beginner', 'Offline', 'Active', '2024-11-04', NULL),
('Java Programming', 'Core Java Programming', 'Programming', 2999, 6, 'Beginner', 'Offline', 'Active', '2024-12-15', NULL),
('Data Structures', 'Data Structures and Algorithms', 'DSA', 5999, 4, 'Beginner', 'Online', 'Active', '2024-10-22', NULL),
('Python Basics', 'Python Programming Fundamentals', 'Programming', 5999, 6, 'Intermediate', 'Offline', 'Active', '2024-10-09', NULL),
('Advanced SQL', 'Advanced SQL Concepts', 'Database', 3999, 10, 'Beginner', 'Offline', 'Active', '2024-10-08', NULL),
('Web Development', 'HTML CSS and JavaScript', 'Web', 5999, 6, 'Beginner', 'Offline', 'Active', '2024-10-04', NULL),
('Operating Systems', 'Operating Systems Fundamentals', 'Core', 6999, 10, 'Beginner', 'Offline', 'Active', '2024-12-21', NULL),
('Computer Networks', 'Computer Networking Concepts', 'Core', 5999, 12, 'Intermediate', 'Offline', 'Active', '2024-12-28', NULL);

INSERT INTO Trainers
(Name, EmailId, MobileNo, Status, JoiningDate,
 Experience, Expertise, CreatedDate, ModifiedDate)
VALUES
('Ramesh Kumar', 'ramesh@gmail.com', '9988776650', 'Active', '2020-01-15', 8, 'SQL Server', '2024-01-01', NULL),
('Priya Sharma', 'priyasharma@gmail.com', '9988776651', 'Active', '2021-03-10', 5, 'Java', '2024-01-02', NULL),
('Arun Reddy', 'arun@gmail.com', '9988776652', 'Active', '2019-06-20', 10, 'Python', '2024-01-03', NULL),
('Divya Rao', 'divya@gmail.com', '9988776653', 'Inactive', '2022-02-05', 4, 'Web Development', '2024-01-04', NULL),
('Suresh Bhat', 'suresh@gmail.com', '9988776654', 'Active', '2018-08-12', 12, 'Data Structures', '2024-01-05', NULL);

INSERT INTO Enrollments
(StudentId, CourseId, EnrollmentDate,
 EnrollmentStatus, ExpiryDate, CreatedDate)
VALUES
(1, 1, '2024-11-01', 'Completed', '2025-01-10', '2024-11-01'),
(2, 2, '2024-11-05', 'Enrolled', '2025-02-05', '2024-11-05'),
(3, 3, '2024-11-10', 'Completed', '2025-01-10', '2024-11-10'),
(4, 4, '2024-11-15', 'Enrolled', '2025-01-15', '2024-11-15'),
(5, 5, '2024-11-20', 'Dropped', NULL, '2024-11-20'),
(6, 6, '2024-11-25', 'Completed', '2025-01-25', '2024-11-25'),
(7, 7, '2024-12-01', 'Enrolled', '2025-03-01', '2024-12-01'),
(8, 8, '2024-12-05', 'Dropped', NULL, '2024-12-05'),
(9, 9, '2024-12-10', 'Completed', '2025-02-10', '2024-12-10'),
(10, 10, '2024-12-15', 'Enrolled', '2025-03-15', '2024-12-15');

INSERT INTO Payments
(StudentId, CourseId, Amount, PaymentDate,
 PaymentMethod, PaymentStatus, TransactionRef, CreatedDate)
VALUES
(1, 1, 6999, '2024-11-01', 'UPI', 'Success', 'TXN1001', '2024-11-01'),
(2, 2, 6999, '2024-11-05', 'Credit Card', 'Success', 'TXN1002', '2024-11-05'),
(3, 3, 5999, '2024-11-10', 'Debit Card', 'Success', 'TXN1003', '2024-11-10'),
(4, 4, 2999, '2024-11-15', 'UPI', 'Pending', 'TXN1004', '2024-11-15'),
(5, 5, 5999, '2024-11-20', 'Net Banking', 'Failed', 'TXN1005', '2024-11-20'),
(6, 6, 5999, '2024-11-25', 'UPI', 'Success', 'TXN1006', '2024-11-25'),
(7, 7, 3999, '2024-12-01', 'Credit Card', 'Success', 'TXN1007', '2024-12-01'),
(8, 8, 5999, '2024-12-05', 'Debit Card', 'Failed', 'TXN1008', '2024-12-05'),
(9, 9, 6999, '2024-12-10', 'UPI', 'Success', 'TXN1009', '2024-12-10'),
(10, 10, 5999, '2024-12-15', 'Net Banking', 'Pending', 'TXN1010', '2024-12-15');

INSERT INTO Trainer_Courses
(TrainerId, CourseId, Status, CreatedDate)
VALUES
(1, 1, 'Active', '2024-10-01'),
(1, 7, 'Active', '2024-10-02'),
(2, 4, 'Active', '2024-10-03'),
(2, 3, 'Active', '2024-10-04'),
(3, 6, 'Active', '2024-10-05'),
(3, 2, 'Active', '2024-10-06'),
(4, 8, 'Active', '2024-10-07'),
(4, 10, 'Inactive', '2024-10-08'),
(5, 5, 'Active', '2024-10-09'),
(5, 9, 'Active', '2024-10-10');