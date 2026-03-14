CREATE DATABASE logg

use logg

CREATE TABLE EmployeeLog (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeId INT,
    Action NVARCHAR(50),
    ActionDate DATETIME
);

go
CREATE TRIGGER trg_AfterInsertEmployee
ON Employeelog
AFTER INSERT
AS
BEGIN
    INSERT INTO EmployeeLog (EmployeeId, Action, ActionDate)
    SELECT Id, 'Employee Added', GETDATE()
    FROM inserted;
END;
go