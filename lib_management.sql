-- Library Management System

-- Drop tables if already exist
DROP TABLE IF EXISTS Issue;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS Members;

-- Create Members Table
CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

-- Create Books Table
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(50),
    available_copies INT
);

-- Create Issue Table
CREATE TABLE Issue (
    issue_id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    issue_date DATE,
    return_date DATE
);

-- Insert Data into Members
INSERT INTO Members VALUES (1, 'Anushka', 'Kolkata');
INSERT INTO Members VALUES (2, 'Rahul', 'Delhi');
INSERT INTO Members VALUES (3, 'Priya', 'Mumbai');

-- Insert Data into Books
INSERT INTO Books VALUES (101, 'Java Basics', 'James Gosling', 5);
INSERT INTO Books VALUES (102, 'SQL Guide', 'Unknown', 3);
INSERT INTO Books VALUES (103, 'Data Structures', 'Mark Allen', 4);

-- Insert Data into Issue
INSERT INTO Issue VALUES (1001, 1, 101, '2026-01-01', '2026-01-10');
INSERT INTO Issue VALUES (1002, 2, 102, '2026-01-02', NULL);
INSERT INTO Issue VALUES (1003, 3, 103, '2026-01-03', '2026-01-08');

-- 1. View issued books with member details
SELECT m.name, b.title, i.issue_date, i.return_date
FROM Issue i
JOIN Members m ON i.member_id = m.member_id
JOIN Books b ON i.book_id = b.book_id;

-- 2. Books currently not returned
SELECT m.name, b.title
FROM Issue i
JOIN Members m ON i.member_id = m.member_id
JOIN Books b ON i.book_id = b.book_id
WHERE i.return_date IS NULL;

-- 3. Count total books issued
SELECT COUNT(*) AS total_issued_books
FROM Issue;

-- 4. Most issued book
SELECT book_id, COUNT(*) AS issue_count
FROM Issue
GROUP BY book_id
ORDER BY issue_count DESC;

-- 5. Members from Kolkata
SELECT * FROM Members
WHERE city = 'Kolkata';

-- 6. Books with available copies less than 5
SELECT * FROM Books
WHERE available_copies < 5;