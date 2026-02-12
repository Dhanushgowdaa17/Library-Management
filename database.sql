-- =========================================
-- Library Management System - SQL Project
-- =========================================

-- 1️⃣ Create Database
CREATE DATABASE IF NOT EXISTS library_project;
USE library_project;

-- 2️⃣ Create Tables

-- Table: Books
CREATE TABLE IF NOT EXISTS books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(100),
    category VARCHAR(50)
);

-- Table: Members
CREATE TABLE IF NOT EXISTS members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100),
    join_date DATE
);

-- Table: Borrow Records
CREATE TABLE IF NOT EXISTS borrow_records (
    record_id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);

-- 3️⃣ Insert Sample Data

-- Books
INSERT INTO books VALUES
(1, 'Harry Potter', 'J.K. Rowling', 'Fantasy'),
(2, 'Atomic Habits', 'James Clear', 'Self-help'),
(3, 'The Alchemist', 'Paulo Coelho', 'Fiction'),
(4, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance');

-- Members
INSERT INTO members VALUES
(101, 'Arjun', '2023-01-10'),
(102, 'Sneha', '2023-02-15'),
(103, 'Ravi', '2023-03-20');

-- Borrow Records
INSERT INTO borrow_records VALUES
(1, 101, 1, '2024-01-01', '2024-01-10'),
(2, 102, 2, '2024-01-05', '2024-01-12'),
(3, 101, 3, '2024-02-01', NULL),
(4, 103, 4, '2024-02-10', '2024-02-20');
