-- ======================================================================
-- Lab Experiment 02 – Implementation of DML Commands in SQL
-- ======================================================================

-- Objective:
-- To implement DML (Data Manipulation Language) commands such as 
-- INSERT, UPDATE, and DELETE using suitable examples.

-- Scenario:
-- You are managing a database for a library with two tables: Books and Members.

-- ======================================================================
-- Step 1: Create Database
DROP DATABASE IF EXISTS LibraryDB;
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- ======================================================================
-- Task 01: Create Tables
-- Create Books and Members tables as per given structure.
CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    author VARCHAR(50),
    published_year YEAR,
    available_copies INT,
    total_copies INT,
    genre VARCHAR(50),
    ISBN VARCHAR(20)
);

CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    membership_date DATE,
    membership_type VARCHAR(20),
    email VARCHAR(100),
    phone_number VARCHAR(20),
    address VARCHAR(100)
);

-- ======================================================================
-- Task 02: Integrity Constraints
-- Ensure that available_copies is always less than or equal to total_copies.
SHOW TABLES;
/* output
	Tables_in_librarydb
	books
	members
*/

ALTER TABLE Books
ADD CONSTRAINT chk_copies CHECK (available_copies <= total_copies);

-- ======================================================================
-- Task 03: Insert a New Book
-- Scenario: Insert a record for the new book titled 
INSERT INTO Books (title, author, published_year, available_copies, total_copies, genre, ISBN)
VALUES ('1984_The Black Swan', 'George Orwell', 1949, 4, 4, 'Dystopian Fiction', 'ISBN1234567890');

SELECT * FROM Books;
/*output
	book_id	 title	                author	        published_year	available_copies	total_copies	genre	            ISBN
	1	     1984_The Black Swan	George Orwell	1949	        4	                4	            Dystopian Fiction	ISBN1234567890
*/

-- ======================================================================
-- Task 04: Add New Members
INSERT INTO Members (first_name, last_name, membership_date, membership_type, email, phone_number, address)
VALUES ('David', 'Lee', '2024-04-15', 'Platinum', 'david.lee@example.com', '9876543210', '123 Street, City');

INSERT INTO Members (first_name, last_name, membership_date, membership_type, email, phone_number, address)
VALUES ('Emma', 'Wilson', '2024-05-22', 'Silver', 'emma.wilson@example.com', '9876501234', '456 Avenue, City');

SELECT * FROM Members;
/*output
	member_id	first_name	last_name	membership_date	 membership_type	email	                phone_number	address
	1	        David	    Lee	        2024-04-15	     Platinum	        david.lee@example.com	9876543210	    123 Street, City
	2	        Emma	    Wilson	    2024-05-22	     Silver	            emma.wilson@example.com	9876501234	    456 Avenue, City
*/

-- ======================================================================
-- Task 05: Update Book Details
SET SQL_SAFE_UPDATES = 0;
UPDATE Books
SET available_copies = available_copies + 2,
    total_copies = total_copies + 2
WHERE title = '1984_The Black Swan';
SET SQL_SAFE_UPDATES = 1;

SELECT * FROM Books;
/* otput
	book_id	 title	                author	        published_year	available_copies	total_copies	genre	            ISBN
	1	     1984_The Black Swan	George Orwell	1949	        6	                6	            Dystopian Fiction	ISBN1234567890
*/

-- ======================================================================
-- Task 06: Modify a Member's Information
SET SQL_SAFE_UPDATES = 0;
UPDATE Members
SET membership_type = 'Gold'
WHERE first_name = 'Emma' AND last_name = 'Wilson';
SET SQL_SAFE_UPDATES = 1;

SELECT * FROM Members;
/* output
	member_id	first_name	last_name	membership_date	membership_type	email	                phone_number	address
	1	        David	    Lee	        2024-04-15	    Platinum	    david.lee@example.com	9876543210	    123 Street, City
	2	        Emma	    Wilson	    2024-05-22	    Gold	        emma.wilson@example.com	9876501234	    456 Avenue, City
*/

-- ======================================================================
-- Task 07: Delete a Book Record
DELETE FROM Books
WHERE title = '1984_The Black Swan';

SELECT * FROM Books;
/*output
	book_id	title	author	published_year	available_copies	total_copies	genre	ISBN
								
*/

-- ======================================================================
-- Task 08: Remove a Member
DELETE FROM Members
WHERE first_name = 'David' AND last_name = 'Lee';

SELECT * FROM Members;
/*output
	member_id	first_name	last_name	membership_date	membership_type	email	                phone_number	address
	2	        Emma	    Wilson	    2024-05-22	    Gold	        emma.wilson@example.com	9876501234	    456 Avenue, City
								
*/

-- ======================================================================
-- Extension
CREATE TABLE Borrowing (
    borrow_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

DESC Borrowing;
/*output
	Field	    Type	Null	Key	  Default	Extra
	borrow_id	int	    NO	    PRI		        auto_increment
	member_id	int	    YES	    MUL		
	book_id  	int 	YES	    MUL		
	borrow_date	date	YES			
	return_date	date	YES			
*/ 