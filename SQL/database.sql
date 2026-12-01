CREATE DATABASE IF NOT EXISTS library_management;

USE library_management;

-- 1. Author Table
CREATE TABLE author (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(100) NOT NULL
);

-- 2. Category Table
CREATE TABLE category (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

-- 3. Publisher Table
CREATE TABLE publisher (
    publisher_id INT PRIMARY KEY AUTO_INCREMENT,
    publisher_name VARCHAR(100) NOT NULL
);

-- 4. Book Table
CREATE TABLE book (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    author_id INT,
    category_id INT,
    publisher_id INT,
    total_copies INT NOT NULL,
    available_copies INT NOT NULL,
    FOREIGN KEY (author_id)
        REFERENCES author(author_id),
    FOREIGN KEY (category_id)
        REFERENCES category(category_id),
    FOREIGN KEY (publisher_id)
        REFERENCES publisher(publisher_id)
);

-- 5. Member Table
CREATE TABLE member (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    registration_date DATE
);

-- 6. Issue Record Table
CREATE TABLE issue_record (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    member_id INT,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Issued',
    FOREIGN KEY (book_id)
        REFERENCES book(book_id),
    FOREIGN KEY (member_id)
        REFERENCES member(member_id)
);

-- 7. Return Record Table
CREATE TABLE return_record (
    return_id INT PRIMARY KEY AUTO_INCREMENT,
    issue_id INT UNIQUE,
    return_date DATE NOT NULL,
    FOREIGN KEY (issue_id)
        REFERENCES issue_record(issue_id)
);

-- 8. Fine Table
CREATE TABLE fine (
    fine_id INT PRIMARY KEY AUTO_INCREMENT,
    return_id INT UNIQUE,
    fine_amount DECIMAL(10,2) DEFAULT 0,
    payment_status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (return_id)
        REFERENCES return_record(return_id)
);

-- Display all tables
SHOW TABLES;