-- =========================================
-- Library Management System - Example Queries
-- =========================================

USE library_project;

-- 1️⃣ View all books
SELECT * FROM books;

-- 2️⃣ View all members
SELECT * FROM members;

-- 3️⃣ See who borrowed which book
SELECT m.member_name, b.title, br.borrow_date, br.return_date
FROM borrow_records br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id;

-- 4️⃣ Count total books borrowed
SELECT COUNT(*) AS total_borrowed
FROM borrow_records;

-- 5️⃣ Members who haven’t returned books yet
SELECT m.member_name, b.title
FROM borrow_records br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id
WHERE br.return_date IS NULL;

-- 6️⃣ Most borrowed book
SELECT b.title, COUNT(br.book_id) AS times_borrowed
FROM borrow_records br
JOIN books b ON br.book_id = b.book_id
GROUP BY b.title
ORDER BY times_borrowed DESC
LIMIT 1;

-- 7️⃣ Books borrowed by a specific member (example: Arjun)
SELECT m.member_name, b.title, br.borrow_date, br.return_date
FROM borrow_records br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id
WHERE m.member_name = 'Arjun';

-- 8️⃣ Total books borrowed by each member
SELECT m.member_name, COUNT(br.record_id) AS total_borrowed
FROM borrow_records br
JOIN members m ON br.member_id = m.member_id
GROUP BY m.member_name
ORDER BY total_borrowed DESC;

-- 9️⃣ Total books in each category
SELECT category, COUNT(book_id) AS total_books
FROM books
GROUP BY category;

-- 10️⃣ Recently borrowed books (last 5 borrowings)
SELECT m.member_name, b.title, br.borrow_date
FROM borrow_records br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id
ORDER BY br.borrow_date DESC
LIMIT 5;
