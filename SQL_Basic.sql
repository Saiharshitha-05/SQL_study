-- Create Database
CREATE DATABASE student_db;
USE student_db;

-- Create Table
CREATE TABLE students (
    roll INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    department VARCHAR(50)
);

-- Insert Records
INSERT INTO students VALUES
(1, 'Harshitha', 20, 'CSE'),
(2, 'Sai', 21, 'ECE'),
(3, 'Adithi', 19, 'IT');

-- View All Students
SELECT * FROM students;

-- Search a Student by Roll
SELECT * FROM students WHERE roll = 2;

-- Update Student Details
UPDATE students
SET age = 22
WHERE roll = 1;

-- Delete a Student
DELETE FROM students WHERE roll = 3;

-- Create Database
CREATE DATABASE library_db;
USE library_db;

-- Book Table
CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(50),
    issued BOOLEAN DEFAULT FALSE
);

-- Insert Data
INSERT INTO books VALUES
(101, 'Java Programming', 'James Gosling', FALSE),
(102, 'Data Structures', 'Mark Allen', TRUE),
(103, 'DBMS Concepts', 'Korth', FALSE);

-- View All Books
SELECT * FROM books;

-- Issue a Book
UPDATE books SET issued = TRUE WHERE book_id = 103;

-- Return a Book
UPDATE books SET issued = FALSE WHERE book_id = 102;

-- Search Book by ID
SELECT * FROM books WHERE book_id = 101;

CREATE DATABASE store_db;
USE store_db;

-- Products Table
CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

-- Insert Sample Data
INSERT INTO products VALUES
(1, 'Laptop', 50000, 10),
(2, 'Mouse', 500, 50),
(3, 'Keyboard', 800, 30);

-- List All Products
SELECT * FROM products;

-- Check Low Stock Items
SELECT * FROM products WHERE stock < 20;

-- Update Stock Quantity
UPDATE products SET stock = stock - 1 WHERE id = 1;

-- Delete a Product
DELETE FROM products WHERE id = 2;
