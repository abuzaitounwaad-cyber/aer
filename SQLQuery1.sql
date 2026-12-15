 USE LibraryDB;
GO

-- 1. Categories
CREATE TABLE Categories (
    ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Description VARCHAR(255)
);

INSERT INTO Categories (ID, Name, Description)
VALUES
(1, 'Fiction', 'Fictional stories'),
(2, 'Science Fiction', 'Science and future stories'),
(3, 'Technology', 'Technology and programming'),
(4, 'History', 'Historical books'),
(5, 'Education', 'Educational books');

-- 2. Books
CREATE TABLE Books (
    ID INT PRIMARY KEY,
    Title VARCHAR(150),
    Author VARCHAR(100),
    Genre VARCHAR(100),
    PublicationYear INT,
    AvailabilityStatus VARCHAR(30),
    CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(ID)
);

INSERT INTO Books
(ID, Title, Author, Genre, PublicationYear, AvailabilityStatus, CategoryID)
VALUES
(1, 'SQL for Beginners', 'John Smith', 'Database', 2022, 'Available', 3),
(2, 'C# Programming', 'David Brown', 'Programming', 2023, 'Available', 3),
(3, 'Database Fundamentals', 'Sara White', 'Database', 2021, 'Available', 5),
(4, 'The Lost World', 'Arthur Conan Doyle', 'Adventure', 2020, 'Available', 2),
(5, 'World History', 'James Wilson', 'History', 2019, 'Available', 4);
-- 3. Members
CREATE TABLE Members (
    ID INT PRIMARY KEY,
    Name VARCHAR(100),
    ContactInformation VARCHAR(30),
    MembershipType VARCHAR(30),
    RegistrationDate DATE
);

INSERT INTO Members
(ID, Name, ContactInformation, MembershipType, RegistrationDate)
VALUES
(1, 'Ahmed', '0791111111', 'Student', '2025-01-01'),
(2, 'Sara', '0792222222', 'Teacher', '2024-01-05'),
(3, 'Lina', '0793333333', 'Student', '2025-02-10'),
(4, 'Khaled', '0794444444', 'Visitor', '2024-06-15'),
(5, 'Noor', '0795555555', 'Student', '2025-03-20');
-- 4. LibraryStaff
CREATE TABLE LibraryStaff (
    ID INT PRIMARY KEY,
    Name VARCHAR(100),
    ContactInformation VARCHAR(30),
    AssignedSection VARCHAR(100),
    EmploymentDate DATE
);

INSERT INTO LibraryStaff
(ID, Name, ContactInformation, AssignedSection, EmploymentDate)
VALUES
(1, 'Mona', '0781111111', 'Technology', '2020-01-10'),
(2, 'Huda', '0782222222', 'History', '2021-03-15'),
(3, 'Omar', '0783333333', 'Education', '2022-05-20'),
(4, 'Ali', '0784444444', 'Fiction', '2023-02-01'),
(5, 'Rana', '0785555555', 'Science', '2024-04-10');
-- 5. MemberBook
CREATE TABLE MemberBook (
    ID INT PRIMARY KEY,
    MemberID INT,
    BookID INT,
    BorrowingDate DATE,
    DueDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Members(ID),
    FOREIGN KEY (BookID) REFERENCES Books(ID)
);

INSERT INTO MemberBook
(ID, MemberID, BookID, BorrowingDate, DueDate, ReturnDate)
VALUES
(1, 1, 1, '2024-01-02', '2024-01-09', '2024-01-12'),
(2, 2, 1, '2024-01-05', '2024-01-12', '2024-01-10'),
(3, 3, 1, '2024-01-08', '2024-01-15', '2024-01-15'),
(4, 4, 1, '2024-01-10', '2024-01-17', NULL),
(5, 1, 2, '2024-02-01', '2024-02-08', '2024-02-07'),
(6, 2, 2, '2024-03-01', '2024-03-08', NULL),
(7, 3, 3, '2025-01-01', '2025-01-08', '2025-01-07'),
(8, 4, 4, '2025-02-01', '2025-02-08', NULL),
(9, 5, 5, '2025-03-01', '2025-03-08', '2025-03-10');
-- 6. Reservations
CREATE TABLE Reservations (
    ID INT PRIMARY KEY,
    MemberID INT,
    BookID INT,
    ReservationDate DATE,
    Status VARCHAR(30),
    FOREIGN KEY (MemberID) REFERENCES Members(ID),
    FOREIGN KEY (BookID) REFERENCES Books(ID)
);

INSERT INTO Reservations
(ID, MemberID, BookID, ReservationDate, Status)
VALUES
(1, 1, 2, '2025-01-01', 'Pending'),
(2, 2, 3, '2025-01-02', 'Completed'),
(3, 3, 1, '2025-01-03', 'Cancelled'),
(4, 4, 4, '2025-01-04', 'Pending'),
(5, 5, 5, '2025-01-05', 'Completed');
-- 7. FinancialFines
CREATE TABLE FinancialFines (
    ID INT PRIMARY KEY,
    MemberID INT,
    Amount DECIMAL(10,2),
    PaymentStatus VARCHAR(20),
    FOREIGN KEY (MemberID) REFERENCES Members(ID)
);

INSERT INTO FinancialFines
(ID, MemberID, Amount, PaymentStatus)
VALUES
(1, 1, 5.00, 'Paid'),
(2, 2, 3.00, 'Unpaid'),
(3, 3, 7.50, 'Paid'),
(4, 4, 2.00, 'Unpaid'),
(5, 5, 4.00, 'Paid');





