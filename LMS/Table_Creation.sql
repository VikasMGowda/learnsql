use LMS
go
CREATE TABLE Students
(
    StudentId INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(50),
    EmailId VARCHAR(50),
    MobileNo VARCHAR(15),
    CreatedDate DATETIME,
    Status VARCHAR(10)
);

use LMS
go
CREATE TABLE Courses
(
    CourseId SMALLINT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100),
    Description VARCHAR(1000),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    DurationWeeks SMALLINT,
    Level VARCHAR(15),
    Mode VARCHAR(10),
    Status VARCHAR(10),
    CreatedDate DATETIME,
    ModifiedDate DATETIME
);

use LMS
go
CREATE TABLE Trainers
(
    TrainerId INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100),
    EmailId VARCHAR(50),
    MobileNo VARCHAR(15),
    Status VARCHAR(10),
    JoiningDate DATE,
    Experience SMALLINT,
    Expertise VARCHAR(100),
    CreatedDate DATETIME,
    ModifiedDate DATETIME
);

use LMS
go
CREATE TABLE Enrollments
(
    EnrollmentId INT IDENTITY(1,1) PRIMARY KEY,
    StudentId INT,
    CourseId SMALLINT,
    EnrollmentDate DATETIME,
    EnrollmentStatus VARCHAR(15),
    ExpiryDate DATETIME,
    CreatedDate DATETIME,

    CONSTRAINT FK_Enrollments_Students
        FOREIGN KEY (StudentId)
        REFERENCES Students(StudentId),

    CONSTRAINT FK_Enrollments_Courses
        FOREIGN KEY (CourseId)
        REFERENCES Courses(CourseId)
);

use lms
go
CREATE TABLE Payments
(
    PaymentId INT IDENTITY(1,1) PRIMARY KEY,
    StudentId INT NOT NULL,
    CourseId SMALLINT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentDate DATETIME NOT NULL DEFAULT GETDATE(),
    PaymentMethod VARCHAR(50),
    PaymentStatus VARCHAR(20),
    TransactionRef VARCHAR(100),
    CreatedDate DATETIME DEFAULT GETDATE(),

    CONSTRAINT FK_Payments_Students
        FOREIGN KEY (StudentId)
        REFERENCES Students(StudentId)
);

use lms
go
CREATE TABLE Trainer_Courses
(
    TrainerCourseId INT IDENTITY(1,1) PRIMARY KEY,
    TrainerId INT,
    CourseId SMALLINT,
    Status VARCHAR(10),
    CreatedDate DATETIME,

    CONSTRAINT FK_TrainerCourses_Trainers
        FOREIGN KEY (TrainerId)
        REFERENCES Trainers(TrainerId),

    CONSTRAINT FK_TrainerCourses_Courses
        FOREIGN KEY (CourseId)
        REFERENCES Courses(CourseId)
);