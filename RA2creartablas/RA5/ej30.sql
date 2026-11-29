CREATE TABLE STUDENT (
    StudentIdentifier INT IDENTITY(1,1) PRIMARY KEY,
    StudentName NVARCHAR(100) NOT NULL,
    YearNumber INT NOT NULL CHECK (YearNumber BETWEEN 1 AND 4)
);

CREATE TABLE COURSE (
    CourseIdentifier INT IDENTITY(1,1) PRIMARY KEY,
    CourseName NVARCHAR(200) NOT NULL,
    Credits INT NOT NULL CHECK (Credits BETWEEN 1 AND 50)
);


CREATE TABLE STUDENT_COURSE (
    StudentIdentifier INT NOT NULL,
    CourseIdentifier INT NOT NULL,
    Grade CHAR(1) NOT NULL CHECK (Grade IN ('A','B','C','D','F')),
    PRIMARY KEY (StudentIdentifier, CourseIdentifier),
    FOREIGN KEY (StudentIdentifier) REFERENCES STUDENT(StudentIdentifier),
    FOREIGN KEY (CourseIdentifier) REFERENCES COURSE(CourseIdentifier)
);