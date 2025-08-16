-- ================================
-- Library Management System (Mini Project)
-- ================================

-- Drop tables if exist (for re-run)
DROP TABLE IF EXISTS Borrow;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS Members;

-- 1. Create Members Table
CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    join_date DATE
);

-- 2. Create Books Table
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(200),
    author VARCHAR(100),
    genre VARCHAR(50),
    published_year INT,
    available_copies INT
);

-- 3. Create Borrow Table
CREATE TABLE Borrow (
    borrow_id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

-- ================================
-- Insert Sample Data
-- ================================
INSERT INTO Members VALUES 
(1,'Mugi','mugilane@gmail.com','9876543210','2025-01-10'),
(2,'Shiva','shivaguru@gmail.com','9876501234','2025-02-05'),
(3,'Nanda','nandakumar@gmail.com','9876511122','2025-03-12');

INSERT INTO Books VALUES
(101,'Database Systems','Navathe','Education',2019,3),
(102,'Clean Code','Robert C. Martin','Programming',2008,2),
(103,'The Alchemist','Paulo Coelho','Fiction',1990,5),
(104,'Python Crash Course','Eric Matthes','Programming',2021,4);

INSERT INTO Borrow VALUES
(1001,1,101,'2025-08-01',NULL),
(1002,2,102,'2025-07-25','2025-08-10'),
(1003,3,103,'2025-07-20',NULL);

-- ================================
-- Useful Queries
-- ================================

-- 1. Find all available books
SELECT title, author, available_copies
FROM Books
WHERE available_copies > 0;

-- 2. Check books borrowed by a member
SELECT M.name, B.title, R.borrow_date, R.return_date
FROM Members M
JOIN Borrow R ON M.member_id = R.member_id
JOIN Books B ON R.book_id = B.book_id
WHERE M.name = 'Alice';

-- 3. Count number of books per genre
SELECT genre, COUNT(*) AS total_books
FROM Books
GROUP BY genre;

-- 4. List overdue books (not returned within 15 days)
SELECT M.name, B.title, R.borrow_date
FROM Borrow R
JOIN Members M ON R.member_id = M.member_id
JOIN Books B ON R.book_id = B.book_id
WHERE R.return_date IS NULL 
AND R.borrow_date < (CURRENT_DATE - INTERVAL '15 days');
