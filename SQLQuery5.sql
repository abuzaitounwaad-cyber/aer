USE LibraryDB;
GO

-- Q4: Insert Omar
INSERT INTO Members
(ID, Name, ContactInformation, MembershipType, RegistrationDate, Email)
VALUES
(6, 'Omar', '9876543210', 'Student', '2024-06-05', 'Omar@gmail.com');

-- Check the result
SELECT *
FROM Members;