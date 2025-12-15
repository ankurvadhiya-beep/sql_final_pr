CREATE DATABASE SmartLibrary;
USE SmartLibrary;

CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author_id INT NOT NULL,
    category VARCHAR(50),
    isbn VARCHAR(30) UNIQUE,
    published_date DATE,
    price DECIMAL(8,2),
    available_copies INT NOT NULL,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
    ON DELETE CASCADE
);

CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone_number VARCHAR(15),
    membership_date DATE NOT NULL
);

CREATE TABLE Transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE NOT NULL,
    return_date DATE,
    fine_amount DECIMAL(8,2),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
    ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
    ON DELETE CASCADE
);

INSERT INTO Authors (name, email) VALUES
('APJ Abdul Kalam', 'kalam@gmail.com'),
('Chetan Bhagat', 'chetan@gmail.com'),
('J K Rowling', NULL);

INSERT INTO Books (title, author_id, category, isbn, published_date, price, available_copies) VALUES
('Wings of Fire', 1, 'Science', 'ISBN101', '1999-01-01', 450, 5),
('Harry Potter', 3, 'Fantasy', 'ISBN102', '2005-06-26', 650, 3),
('Half Girlfriend', 2, 'Fiction', 'ISBN103', '2016-08-10', 300, 4);

INSERT INTO Members (name, email, phone_number, membership_date) VALUES
('Rahul', 'rahul@gmail.com', '9999999999', '2021-01-10'),
('Amit', NULL, '8888888888', '2023-03-15');

INSERT INTO Transactions (member_id, book_id, borrow_date, return_date, fine_amount) VALUES
(1, 1, '2024-01-01', '2024-01-10', 20),
(2, 2, '2024-02-05', NULL, 0);

SELECT * FROM Books
WHERE category = 'Science' AND price < 500;

SELECT * FROM Books
WHERE title LIKE '%Harry%';

SELECT * FROM Books
WHERE NOT available_copies = 0;

SELECT * FROM Members
WHERE membership_date > '2020-01-01'
OR member_id IN (
    SELECT member_id
    FROM Transactions
    GROUP BY member_id
    HAVING COUNT(*) > 3
);

SELECT * FROM Books ORDER BY title;

SELECT member_id, COUNT(*) AS total_books
FROM Transactions
GROUP BY member_id;

SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category;

SELECT AVG(price) FROM Books;

SELECT book_id, COUNT(*) AS borrow_count
FROM Transactions
GROUP BY book_id
ORDER BY borrow_count DESC
LIMIT 1;

SELECT SUM(fine_amount) FROM Transactions;

SELECT b.title, a.name
FROM Books b
INNER JOIN Authors a ON b.author_id = a.author_id;

SELECT m.name, t.transaction_id
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id;

SELECT b.title, t.transaction_id
FROM Transactions t
RIGHT JOIN Books b ON t.book_id = b.book_id;

SELECT m.name, t.transaction_id
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
UNION
SELECT m.name, t.transaction_id
FROM Members m
RIGHT JOIN Transactions t ON m.member_id = t.member_id;

SELECT a1.name, a2.name
FROM Authors a1, Authors a2
WHERE a1.author_id <> a2.author_id;

SELECT b.title, m.name
FROM Books b
CROSS JOIN Members m;

SELECT * FROM Books
WHERE book_id IN (
    SELECT book_id FROM Transactions
);

SELECT * FROM Members m
WHERE EXISTS (
    SELECT 1
    FROM Transactions t
    WHERE t.member_id = m.member_id
);

SELECT title, YEAR(published_date)
FROM Books;

SELECT transaction_id,
DATEDIFF(return_date, borrow_date)
FROM Transactions;

SELECT DATE_FORMAT(borrow_date, '%d-%m-%Y')
FROM Transactions;

SELECT UPPER(title) FROM Books;

SELECT TRIM(name) FROM Authors;

SELECT IFNULL(email, 'Not Provided') FROM Members;

SELECT book_id,
COUNT(*) AS borrow_count,
RANK() OVER (ORDER BY COUNT(*) DESC)
FROM Transactions
GROUP BY book_id;

SELECT member_id,
COUNT(*) OVER (
PARTITION BY member_id
ORDER BY borrow_date
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
)
FROM Transactions;

SELECT borrow_date,
AVG(fine_amount) OVER (
ORDER BY borrow_date
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
)
FROM Transactions;

SELECT m.member_id,
CASE
    WHEN COUNT(t.transaction_id) > 0 THEN 'Active'
    ELSE 'Inactive'
END
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
GROUP BY m.member_id;

SELECT title,
CASE
    WHEN YEAR(published_date) > 2020 THEN 'New Arrival'
    WHEN YEAR(published_date) < 2000 THEN 'Classic'
    ELSE 'Regular'
END
FROM Books;
