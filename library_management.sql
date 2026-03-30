
CREATE DATABASE LibraryDB;
USE LibraryDB;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50) NOT NULL,
    Course VARCHAR(30),
    Year INT,
    Phone VARCHAR(15) UNIQUE
);

CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    Author VARCHAR(50),
    Category VARCHAR(30),
    Price DECIMAL(8,2),
    AvailableCopies INT CHECK (AvailableCopies >= 0)
);

CREATE TABLE IssueBook (
    IssueID INT PRIMARY KEY,
    StudentID INT,
    BookID INT,
    IssueDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

INSERT INTO Students VALUES
(1, 'Rahul Sharma', 'BCA', 1, '9876543210'),
(2, 'Priya Verma', 'B.Tech', 2, '9876543211'),
(3, 'Aman Singh', 'BCA', 3, '9876543212'),
(4, 'Sneha Gupta', 'BBA', 1, '9876543213'),
(5, 'Rohit Kumar', 'B.Tech', 4, '9876543214');

INSERT INTO Books VALUES
(101, 'Database Management System', 'Korth', 'DBMS', 550.00, 5),
(102, 'Operating System Concepts', 'Galvin', 'OS', 650.00, 3),
(103, 'Computer Networks', 'Forouzan', 'Networking', 500.00, 4),
(104, 'Python Programming', 'Reema Thareja', 'Programming', 450.00, 6),
(105, 'Data Structures', 'Seymour Lipschutz', 'DSA', 400.00, 2);

INSERT INTO IssueBook VALUES
(1, 1, 101, '2026-03-01', '2026-03-10'),
(2, 2, 103, '2026-03-05', '2026-03-15'),
(3, 3, 104, '2026-03-06', '2026-03-12'),
(4, 1, 102, '2026-03-07', NULL),
(5, 5, 105, '2026-03-08', NULL);

SELECT * FROM Students;

SELECT * FROM Books;

SELECT StudentName, Year
FROM Students
WHERE Course = 'BCA';

SELECT Title, Price
FROM Books
WHERE Price > 500;

SELECT COUNT(*) AS TotalBooks
FROM Books;

SELECT AVG(Price) AS AveragePrice
FROM Books;

SELECT MAX(Price) AS HighestPrice,
       MIN(Price) AS LowestPrice
FROM Books;

SELECT Students.StudentName, Books.Title, IssueBook.IssueDate
FROM IssueBook
INNER JOIN Students ON IssueBook.StudentID = Students.StudentID
INNER JOIN Books ON IssueBook.BookID = Books.BookID;

SELECT Students.StudentName, Books.Title
FROM IssueBook
INNER JOIN Students ON IssueBook.StudentID = Students.StudentID
INNER JOIN Books ON IssueBook.BookID = Books.BookID
WHERE ReturnDate IS NULL;

SELECT Students.StudentName, COUNT(IssueBook.BookID) AS BooksIssued
FROM Students
LEFT JOIN IssueBook ON Students.StudentID = IssueBook.StudentID
GROUP BY Students.StudentName;

CREATE VIEW StudentBookView AS
SELECT Students.StudentName, Books.Title, IssueBook.IssueDate
FROM IssueBook
INNER JOIN Students ON IssueBook.StudentID = Students.StudentID
INNER JOIN Books ON IssueBook.BookID = Books.BookID;

SELECT * FROM StudentBookView;

CREATE INDEX idx_book_title
ON Books(Title);

SELECT StudentName
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM IssueBook
    WHERE BookID = 101
);

UPDATE Books
SET AvailableCopies = AvailableCopies - 1
WHERE BookID = 101;

DELETE FROM Students
WHERE StudentID = 4;
```
