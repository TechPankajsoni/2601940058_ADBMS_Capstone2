# Library Management System

## ADBMS Capstone Project Documentation

### Student Information

- **Name:** Pankaj Soni
- **Roll Number:** 2601940058
- **Course:** MCA (Artificial Intelligence & Machine Learning)
- **University:** K.R. Mangalam University
- **Subject:** Advanced Database Management System (ADBMS)
- **Project:** Library Management System Using MySQL and MongoDB

---

## 1. Introduction

The Library Management System is a database-oriented project developed to manage books, authors, publishers, categories, library members, book issuing, returns, fines and book reviews.

The project demonstrates the practical implementation of relational and non-relational database management systems using MySQL and MongoDB.

MySQL manages structured library records, while MongoDB stores flexible book review documents.

## 2. Problem Statement

Traditional manual library management can create several problems:

- Difficulty maintaining book records.
- Duplicate data entry.
- Difficulty tracking borrowed books.
- Incorrect fine calculations.
- Difficulty identifying overdue books.
- Time-consuming report generation.

This project addresses these problems through organized database tables, relationships, constraints and SQL queries.

## 3. Project Objectives

- Design a relational library database.
- Implement primary and foreign keys.
- Reduce data redundancy through normalization.
- Manage book inventory and availability.
- Maintain library member information.
- Track book issues and returns.
- Calculate overdue fines.
- Implement SQL joins and aggregate functions.
- Demonstrate database indexing.
- Store book reviews using MongoDB.
- Generate useful library reports.
- Design an Entity Relationship Diagram.

## 4. Tools and Technologies

| Technology      | Purpose                                |
| --------------- | -------------------------------------- |
| MySQL Server    | Relational database management         |
| MySQL Workbench | SQL execution and ER diagram           |
| MongoDB         | Document-oriented database             |
| MongoDB Compass | MongoDB graphical interface            |
| MongoDB Shell   | NoSQL query execution                  |
| VS Code         | Code and documentation editing         |
| SQL             | Relational database operations         |
| JSON            | Book review data storage and import    |
| Git and GitHub  | Planned version control and submission |

## 5. System Architecture

The project contains two database components.

### Relational Database Component

MySQL stores:

- Authors
- Categories
- Publishers
- Books
- Members
- Issue records
- Return records
- Fines

### Non-Relational Database Component

MongoDB stores:

- Book reviews
- Reviewer information
- Book ratings
- Review dates

The two databases demonstrate different data storage approaches. They use corresponding book and member identifiers, but automatic synchronization is not implemented.

## 6. Database Design

Database Name: library_management

The relational database contains eight tables.

| Table     | Purpose                      |
| --------- | ---------------------------- |
| author    | Stores author information    |
| category  | Stores book categories       |
| publisher | Stores publisher information |
