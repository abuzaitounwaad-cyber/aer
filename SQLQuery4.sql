USE LibraryDB;
GO

-- Q1
SELECT *
FROM Members
WHERE RegistrationDate = '2025-01-01';

-- Q2
SELECT *
FROM Books
WHERE Title = 'Database Fundamentals';
--Q3--
ALTER TABLE Members
ADD Email VARCHAR(100);
--Q4---
INSERT INTO Members
(ID, Name, ContactInformation, MembershipType, RegistrationDate, Email)
VALUES
(6, 'Omar', '9876543210', 'Student', '2024-06-05', 'Omar@gmail.com');
--Q5--
SELECT DISTINCT Members.*
FROM Members
INNER JOIN Reservations
ON Members.ID
= Reservations.MemberID;
--q6--
SELECT DISTINCT Members.*
FROM Members
INNER JOIN MemberBook
ON Members.ID = MemberBook.MemberID
INNER JOIN Books
ON MemberBook.BookID = Books.ID
WHERE Books.Title = 'SQL for Beginners';
--q7--
SELECT DISTINCT Members.*
FROM Members
INNER JOIN MemberBook
ON Members.ID = MemberBook.MemberID
INNER JOIN Books
ON MemberBook.BookID = Books.ID
WHERE Books.Title = 'C# Programming'
AND MemberBook.ReturnDate IS NOT NULL;
--q8--
SELECT DISTINCT Members.*
FROM Members
INNER JOIN MemberBook
ON Members.ID = MemberBook.MemberID
WHERE MemberBook.ReturnDate > MemberBook.DueDate;
--q9--
SELECT Books.Title, COUNT(MemberBook.BookID) AS BorrowCount
FROM Books
INNER JOIN MemberBook
ON Books.ID = MemberBook.BookID
GROUP BY Books.Title
HAVING COUNT(MemberBook.BookID) > 3
--q10--
SELECT DISTINCT Members.*
FROM Members
INNER JOIN MemberBook
ON Members.ID = MemberBook.MemberID
WHERE MemberBook.BorrowingDate
BETWEEN '2024-01-01' AND '2024-01-10'
--q11--
SELECT COUNT(*) AS TotalBooks
FROM Books;
--q12--
SELECT DISTINCT Members.*
FROM Members
INNER JOIN MemberBook
ON Members.ID = MemberBook.MemberID
WHERE MemberBook.ReturnDate IS NULL;
--q13--
SELECT DISTINCT Members.*
FROM Members
INNER JOIN MemberBook
ON Members.ID = MemberBook.MemberID
INNER JOIN Books
ON MemberBook.BookID = Books.ID
INNER JOIN Categories
ON Books.CategoryID = Categories.ID
WHERE Categories.Name = 'Science Fiction';







































