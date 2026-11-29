CREATE TABLE EMPLOYEE (
    EmployeeIdentifier INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeName NVARCHAR(100) NOT NULL,
    TelephoneNumber NVARCHAR(30) NOT NULL,
    PositionName NVARCHAR(50) NOT NULL CHECK (PositionName IN
        ('manager','software engineer','IT technician','data analyst'))
);

CREATE TABLE TRAINING_PROGRAM (
    ProgramIdentifier INT IDENTITY(1,1) PRIMARY KEY,
    ProgramName NVARCHAR(200) NOT NULL,
    DurationDays INT NOT NULL CHECK (DurationDays BETWEEN 1 AND 30)
);

CREATE TABLE EMPLOYEE_PROGRAM (
    EmployeeIdentifier INT NOT NULL,
    ProgramIdentifier INT NOT NULL,
    CompletionStatus NVARCHAR(20) NOT NULL CHECK (CompletionStatus IN
        ('completed','incompleted')),
    PRIMARY KEY (EmployeeIdentifier, ProgramIdentifier),
    FOREIGN KEY (EmployeeIdentifier) REFERENCES EMPLOYEE(EmployeeIdentifier),
    FOREIGN KEY (ProgramIdentifier) REFERENCES TRAINING_PROGRAM(ProgramIdentifier)
);