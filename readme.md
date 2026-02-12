# Library Management System (SQL Project)

## 🏆 Project Objective
A simple relational database system built using MySQL to manage library operations.  
This project allows tracking of books, library members, and borrow/return records, while also providing insights into borrowing trends.

---

## 🛠️ Tools Used
- MySQL
- MySQL Workbench (for running SQL scripts)

---

## 📦 Database Structure

### 1. Books
| Column Name | Data Type | Description |
| ----------- | --------- | ----------- |
| book_id     | INT       | Primary Key |
| title       | VARCHAR   | Book title |
| author      | VARCHAR   | Author name |
| category    | VARCHAR   | Book category |

### 2. Members
| Column Name | Data Type | Description |
| ----------- | --------- | ----------- |
| member_id   | INT       | Primary Key |
| member_name | VARCHAR   | Member name |
| join_date   | DATE      | Membership start date |

### 3. Borrow Records
| Column Name | Data Type | Description |
| ----------- | --------- | ----------- |
| record_id   | INT       | Primary Key |
| member_id   | INT       | Foreign Key (References Members) |
| book_id     | INT       | Foreign Key (References Books) |
| borrow_date | DATE      | Date of borrowing |
| return_date | DATE      | Date of return (NULL if not returned) |

---

## 📂 Project Files

1. `database.sql` – Contains:
   - CREATE DATABASE statement
   - CREATE TABLE statements for books, members, and borrow_records
   - Sample INSERT data

2. `queries.sql` – Contains:
   - Example SELECT queries for retrieving library data
   - Queries demonstrating JOIN, COUNT, GROUP BY, WHERE, NULL handling, and LIMIT

---

## 📈 Example Queries & Features

- View all books and members
- Track borrowing history
- Identify books that have not been returned
- Find the most borrowed book
- Count total books borrowed per member
- List recently borrowed books
- Analyze category-wise book distribution

---

## 💡 Concepts Learned / Demonstrated

- Database creation and table design
- PRIMARY KEY and FOREIGN KEY constraints
- INSERT statements for sample data
- SELECT statements with:
  - INNER JOIN
  - Aggregate functions (`COUNT()`, `GROUP BY`)
  - Filtering with `WHERE` and `NULL` handling
  - Sorting and limiting results (`ORDER BY`, `LIMIT`)

---

## 🎯 Key Takeaways

- Built a small but complete relational database system
- Practiced SQL queries commonly asked in interviews
- Gained experience in designing normalized tables and handling relationships
- Can be extended to advanced features like book reservations, late fee calculations, or user roles
