# Smart Library Management System (SQL Project)

## Project Overview
This project is a **Smart Library Management System** developed using **MySQL**.  
It is designed for academic/exam purposes and demonstrates practical usage of core and advanced SQL concepts.

The system manages:
- Books
- Authors
- Members
- Transactions (Borrow & Return)

## Objectives
- Manage library data efficiently
- Track book borrow/return transactions
- Analyze book and member activity using SQL queries
- Demonstrate mastery of SQL clauses, joins, subqueries, functions, and window functions

## Database Schema
### Tables
1. **Authors**
   - author_id (PRIMARY KEY, AUTO_INCREMENT)
   - name (NOT NULL)
   - email (UNIQUE)

2. **Books**
   - book_id (PRIMARY KEY, AUTO_INCREMENT)
   - title (NOT NULL)
   - author_id (FOREIGN KEY)
   - category
   - isbn (UNIQUE)
   - published_date
   - price
   - available_copies

3. **Members**
   - member_id (PRIMARY KEY, AUTO_INCREMENT)
   - name (NOT NULL)
   - email
   - phone_number
   - membership_date

4. **Transactions**
   - transaction_id (PRIMARY KEY, AUTO_INCREMENT)
   - member_id (FOREIGN KEY)
   - book_id (FOREIGN KEY)
   - borrow_date
   - return_date
   - fine_amount

## SQL Concepts Used
- Clauses: WHERE, ORDER BY, GROUP BY, HAVING, LIMIT
- Operators: AND, OR, NOT, LIKE, IN, EXISTS
- Constraints: PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, AUTO_INCREMENT
- Joins: INNER, LEFT, RIGHT, FULL OUTER (using UNION), SELF JOIN, CROSS JOIN
- Subqueries (IN, EXISTS)
- Date & Time Functions
- String Functions
- Aggregate Functions
- Window Functions (RANK, COUNT, AVG with ROWS BETWEEN)
- CASE Expressions

## Features Implemented
- CRUD operations on all entities
- Book availability and borrowing analysis
- Member activity tracking
- Ranking of most borrowed books
- Membership status (Active / Inactive)
- Book categorization (New Arrival, Classic, Regular)

## How to Run
1. Open MySQL Workbench / phpMyAdmin
2. Copy and run the provided SQL script file
3. Execute queries sequentially

## Academic Note
This project strictly uses **only syllabus-approved SQL concepts**  
and is suitable for **exam submission and viva**.

---

**Quality is our Motto**  
Smart Library Management System – SQL Project
