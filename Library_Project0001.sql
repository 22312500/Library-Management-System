-- LIBRARY MANAGEMENT SYSTEM
-- CMPE343 DATABASE PROJECT

CREATE DATABASE IF NOT EXISTS library_management;
USE library_management;

-- ==========================================
-- PART 1: CREATE TABLES (DDL)
-- ==========================================

CREATE TABLE IF NOT EXISTS categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS librarians (
    librarian_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author_id INT NOT NULL,
    category_id INT NOT NULL,
    publication_year INT,
    quantity INT NOT NULL DEFAULT 1,
    FOREIGN KEY (author_id)
        REFERENCES authors(author_id),
    FOREIGN KEY (category_id)
        REFERENCES categories(category_id),
    CHECK (quantity >= 0),
    CHECK (publication_year > 0)
);

CREATE TABLE IF NOT EXISTS loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    librarian_id INT NOT NULL,
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE DEFAULT NULL,
    FOREIGN KEY (book_id)
        REFERENCES books(book_id),
    FOREIGN KEY (member_id)
        REFERENCES members(member_id),
    FOREIGN KEY (librarian_id)
        REFERENCES librarians(librarian_id),
    CHECK (due_date >= loan_date),
    CHECK (return_date >= loan_date)
);

-- ==========================================
-- PART 2: INSERT SAMPLE DATA (DML)
-- ==========================================

INSERT INTO categories VALUES
(1, 'Computer Science'),
(2, 'Engineering'),
(3, 'Business'),
(4, 'Literature'),
(5, 'History');

INSERT INTO authors VALUES
(1, 'James Carter'),
(2, 'Emma Wilson'),
(3, 'Daniel Morgan'),
(4, 'Sara Mitchell'),
(5, 'Michael Brown'),
(6, 'Olivia Adams');

INSERT INTO members VALUES
(1, 'Ahmed Ali', 'ahmed@example.com', '555-0101'),
(2, 'Sara Hassan', 'sara@example.com', '555-0102'),
(3, 'Omar Khalid', 'omar@example.com', '555-0103'),
(4, 'Lina Ahmed', 'lina@example.com', '555-0104'),
(5, 'Yusuf Salem', 'yusuf@example.com', '555-0105'),
(6, 'Maya Noor', 'maya@example.com', NULL);

INSERT INTO librarians VALUES
(1, 'Adam Smith', 'adam@example.com'),
(2, 'Nora Amin', 'nora@example.com'),
(3, 'David Jones', 'david@example.com');

INSERT INTO books VALUES
(1, 'Introduction to Databases', 1, 1, 2023, 4),
(2, 'Programming Fundamentals', 2, 1, 2022, 3),
(3, 'Computer Networks Essentials', 1, 1, 2024, 2),
(4, 'Engineering Basics', 3, 2, 2021, 2),
(5, 'Introduction to Electronics', 3, 2, 2023, 3),
(6, 'Principles of Management', 4, 3, 2020, 2),
(7, 'Business and Marketing', 4, 3, 2024, 1),
(8, 'Stories of Tomorrow', 5, 4, 2019, 2),
(9, 'A Journey Through History', 6, 5, 2022, 1),
(10, 'Modern World History', 6, 5, 2024, 2);

INSERT INTO loans VALUES
(1, 1, 1, 1,
 DATE_SUB(CURDATE(), INTERVAL 40 DAY),
 DATE_SUB(CURDATE(), INTERVAL 26 DAY),
 DATE_SUB(CURDATE(), INTERVAL 30 DAY)),

(2, 2, 2, 2,
 DATE_SUB(CURDATE(), INTERVAL 35 DAY),
 DATE_SUB(CURDATE(), INTERVAL 21 DAY),
 DATE_SUB(CURDATE(), INTERVAL 18 DAY)),

(3, 1, 3, 1,
 DATE_SUB(CURDATE(), INTERVAL 25 DAY),
 DATE_SUB(CURDATE(), INTERVAL 11 DAY),
 DATE_SUB(CURDATE(), INTERVAL 13 DAY)),

(4, 3, 1, 2,
 DATE_SUB(CURDATE(), INTERVAL 20 DAY),
 DATE_SUB(CURDATE(), INTERVAL 6 DAY),
 NULL),

(5, 4, 2, 3,
 DATE_SUB(CURDATE(), INTERVAL 18 DAY),
 DATE_SUB(CURDATE(), INTERVAL 4 DAY),
 NULL),

(6, 6, 4, 1,
 DATE_SUB(CURDATE(), INTERVAL 16 DAY),
 DATE_SUB(CURDATE(), INTERVAL 2 DAY),
 DATE_SUB(CURDATE(), INTERVAL 1 DAY)),

(7, 2, 3, 2,
 DATE_SUB(CURDATE(), INTERVAL 12 DAY),
 DATE_ADD(CURDATE(), INTERVAL 2 DAY),
 NULL),

(8, 5, 5, 3,
 DATE_SUB(CURDATE(), INTERVAL 10 DAY),
 DATE_ADD(CURDATE(), INTERVAL 4 DAY),
 NULL),

(9, 1, 1, 1,
 DATE_SUB(CURDATE(), INTERVAL 7 DAY),
 DATE_ADD(CURDATE(), INTERVAL 7 DAY),
 NULL),

(10, 7, 4, 2,
 DATE_SUB(CURDATE(), INTERVAL 5 DAY),
 DATE_ADD(CURDATE(), INTERVAL 9 DAY),
 NULL),

(11, 8, 5, 3,
 DATE_SUB(CURDATE(), INTERVAL 3 DAY),
 DATE_ADD(CURDATE(), INTERVAL 11 DAY),
 NULL),

(12, 3, 2, 1,
 DATE_SUB(CURDATE(), INTERVAL 2 DAY),
 DATE_ADD(CURDATE(), INTERVAL 12 DAY),
 NULL);

-- ==========================================
-- PART 3: UPDATE AND DELETE OPERATIONS
-- ==========================================

-- Update book quantity

UPDATE books
SET quantity = 3
WHERE book_id = 4;

-- Insert temporary category

INSERT INTO categories VALUES
(99, 'Temporary Category');

-- Update temporary category

UPDATE categories
SET category_name = 'Temporary Example'
WHERE category_id = 99;

-- Delete temporary category

DELETE FROM categories
WHERE category_id = 99;

-- ==========================================
-- PART 4: DISPLAY ALL TABLES
-- ==========================================

SHOW TABLES;

SELECT * FROM categories;
SELECT * FROM authors;
SELECT * FROM members;
SELECT * FROM librarians;
SELECT * FROM books;
SELECT * FROM loans;

-- ==========================================
-- PART 5: 15 MANAGEMENT QUERIES
-- ==========================================

-- Q1: Display books with authors and categories

SELECT b.book_id, b.title,
       a.author_name, c.category_name
FROM books b
JOIN authors a ON b.author_id = a.author_id
JOIN categories c ON b.category_id = c.category_id
ORDER BY b.book_id;

-- Q2: Find available books

SELECT b.book_id, b.title, b.quantity,
       COUNT(l.loan_id) AS borrowed,
       b.quantity - COUNT(l.loan_id) AS available
FROM books b
LEFT JOIN loans l
ON b.book_id = l.book_id
AND l.return_date IS NULL
GROUP BY b.book_id, b.title, b.quantity
HAVING b.quantity - COUNT(l.loan_id) > 0
ORDER BY available DESC;

-- Q3: Display currently borrowed books

SELECT l.loan_id, b.title, m.full_name,
       l.loan_date, l.due_date
FROM loans l
JOIN books b ON l.book_id = b.book_id
JOIN members m ON l.member_id = m.member_id
WHERE l.return_date IS NULL
ORDER BY l.due_date;

-- Q4: Find overdue loans

SELECT l.loan_id, m.full_name, b.title,
       l.due_date,
       DATEDIFF(CURDATE(), l.due_date) AS days_overdue
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL
AND l.due_date < CURDATE()
ORDER BY days_overdue DESC;

-- Q5: Count books and copies per category

SELECT c.category_name,
       COUNT(b.book_id) AS titles,
       COALESCE(SUM(b.quantity), 0) AS total_copies
FROM categories c
LEFT JOIN books b
ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_copies DESC;

-- Q6: Find the most borrowed books

SELECT b.title,
       COUNT(l.loan_id) AS total_loans
FROM books b
JOIN loans l ON b.book_id = l.book_id
GROUP BY b.book_id, b.title
ORDER BY total_loans DESC;

-- Q7: Count loans for each member

SELECT m.full_name,
       COUNT(l.loan_id) AS total_loans
FROM members m
LEFT JOIN loans l ON m.member_id = l.member_id
GROUP BY m.member_id, m.full_name
ORDER BY total_loans DESC;

-- Q8: Summarize loan statuses

SELECT COUNT(*) AS total_loans,
       SUM(CASE WHEN return_date IS NOT NULL
           THEN 1 ELSE 0 END) AS returned,
       SUM(CASE WHEN return_date IS NULL
           THEN 1 ELSE 0 END) AS active,
       SUM(CASE WHEN return_date IS NULL
           AND due_date < CURDATE()
           THEN 1 ELSE 0 END) AS overdue
FROM loans;

-- Q9: Calculate average borrowing duration

SELECT ROUND(
       AVG(DATEDIFF(return_date, loan_date)), 2
       ) AS avg_days_borrowed
FROM loans
WHERE return_date IS NOT NULL;

-- Q10: Count loans handled by each librarian

SELECT lib.full_name,
       COUNT(l.loan_id) AS loans_handled
FROM librarians lib
LEFT JOIN loans l
ON lib.librarian_id = l.librarian_id
GROUP BY lib.librarian_id, lib.full_name
ORDER BY loans_handled DESC;

-- Q11: Find books that were never borrowed

SELECT b.book_id, b.title
FROM books b
WHERE NOT EXISTS (
    SELECT 1
    FROM loans l
    WHERE l.book_id = b.book_id
);

-- Q12: Monthly borrowing statistics

SELECT DATE_FORMAT(loan_date, '%Y-%m') AS loan_month,
       COUNT(*) AS total_loans
FROM loans
GROUP BY DATE_FORMAT(loan_date, '%Y-%m')
ORDER BY loan_month;

-- Q13: Format member contact information

SELECT member_id,
       CONCAT(UPPER(full_name), ' - ', email)
       AS contact_details
FROM members
ORDER BY member_id;

-- Q14: Estimate overdue fines at $0.50 per day

SELECT l.loan_id, m.full_name, b.title,
       DATEDIFF(CURDATE(), l.due_date) AS days_late,
       ROUND(
           DATEDIFF(CURDATE(), l.due_date) * 0.50, 2
       ) AS estimated_fine_usd
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL
AND l.due_date < CURDATE()
ORDER BY estimated_fine_usd DESC;

-- Q15: Find books with above-average borrowing counts

SELECT b.title,
       COUNT(l.loan_id) AS total_loans
FROM books b
LEFT JOIN loans l ON b.book_id = l.book_id
GROUP BY b.book_id, b.title
HAVING COUNT(l.loan_id) > (
    SELECT AVG(book_loan_count)
    FROM (
        SELECT COUNT(l2.loan_id) AS book_loan_count
        FROM books b2
        LEFT JOIN loans l2
        ON b2.book_id = l2.book_id
        GROUP BY b2.book_id
    ) AS loan_counts
)
ORDER BY total_loans DESC;

-- END OF PROJECT