# Library Management System Using MySQL and MongoDB

## Advanced Database Management Systems – Capstone Project

### Student Information

- **Name:** Pankaj Soni
- **Roll Number:** 2601940058
- **Course:** MCA (Artificial Intelligence & Machine Learning)
- **University:** K.R. Mangalam University
- **Subject:** Advanced Database Management Systems
- **Subject Code:** CSE603
- **Section:** A
- **Instructor:** Dr Reenu

## Project Overview

The Library Management System is a database capstone project developed using MySQL and MongoDB.

The project manages books, authors, publishers, categories, library members, book issuing, returns, fines and book reviews.

It demonstrates relational and non-relational database concepts through a practical library management scenario.

## Project Objectives

- Design a relational database.
- Implement primary and foreign keys.
- Apply database normalization concepts.
- Perform SQL queries and joins.
- Generate library management reports.
- Implement database indexing.
- Store book reviews using MongoDB.
- Perform NoSQL filtering and aggregation.
- Compare SQL and NoSQL databases.

## Technologies Used

| Technology      | Purpose                               |
| --------------- | ------------------------------------- |
| MySQL           | Relational database management        |
| MySQL Workbench | SQL execution and ER modelling        |
| MongoDB         | Document-based data storage           |
| MongoDB Compass | Database management and visualization |
| MongoDB Shell   | NoSQL query execution                 |
| JSON            | Book review data                      |
| VS Code         | Project development and documentation |
| PowerPoint      | Project presentation                  |
| Git and GitHub  | Version control and submission        |

## MySQL Database

Database name: `library_management`

### Database Tables

| Table         | Purpose                      |
| ------------- | ---------------------------- |
| author        | Stores author information    |
| category      | Stores book categories       |
| publisher     | Stores publisher information |
| book          | Manages book inventory       |
| member        | Stores registered members    |
| issue_record  | Tracks issued books          |
| return_record | Tracks returned books        |
| fine          | Manages late-return fines    |

## MongoDB Database

- Database: `library_management`
- Collection: `book_reviews`

The MongoDB collection stores book titles, book IDs, member IDs, reviewer names, ratings, reviews and review dates.

## Key Features

- Book inventory management
- Member management
- Book issue and return tracking
- Overdue book identification
- Fine management
- Category-wise reporting
- Book popularity analysis
- SQL indexing
- MongoDB document filtering
- MongoDB aggregation
- MongoDB indexing
- ER diagram and database relationships

## Project Results

| Parameter                    | Result |
| ---------------------------- | -----: |
| MySQL Tables                 |      8 |
| Authors                      |      5 |
| Categories                   |      5 |
| Publishers                   |      5 |
| Book Titles                  |      5 |
| Total Book Copies            |     39 |
| Available Copies             |     34 |
| Registered Members           |      5 |
| Total Issue Records          |      7 |
| Currently Issued Books       |      5 |
| Returned Books               |      2 |
| Overdue Books During Testing |      4 |
| Fine Records                 |      2 |
| Total Fine Amount            |  40.00 |
| MongoDB Review Documents     |      5 |
| Five-Star Reviews            |      3 |
| Average Rating               |    4.6 |
| Custom SQL Indexes           |      3 |
| Custom MongoDB Indexes       |      1 |

## Project Folder Structure

```text
2601940058_ADBMS_Capstone/
├── ER_Diagram/
│   └── Library_Management_ER_Diagram.mwb
├── MongoDB/
│   └── book_reviews.json
├── Presentation/
│   └── Library_Management_System_Presentation.pptx
├── Reports/
│   ├── Final_Project_Report.md
│   ├── Normalization_Report.md
│   ├── Project_Documentation.md
│   ├── SQL_NoSQL_Comparison.md
│   └── Testing_Report.md
├── Screenshots/
├── SQL/
│   ├── database.sql
│   ├── sample_data.sql
│   ├── queries.sql
│   ├── indexing.sql
│   └── reports.sql
└── README.md
```

## How to Run the Project

### MySQL Implementation

1. Open MySQL Workbench.
2. Connect to the local MySQL server.
3. Execute `database.sql`.
4. Execute `sample_data.sql` once on the newly created database.
5. Execute `queries.sql`.
6. Execute `indexing.sql` once to create the custom indexes.
7. Execute `reports.sql`.
8. Verify the generated results.

### MongoDB Implementation

1. Open MongoDB Compass.
2. Connect to the MongoDB server.
3. Create the `library_management` database.
4. Create the `book_reviews` collection.
5. Import `book_reviews.json` once into the empty collection.
6. Perform filtering and aggregation.
7. Create and verify the book title index.

## Database Concepts Demonstrated

- Database normalization
- Entity Relationship modelling
- Primary keys
- Foreign keys
- Referential integrity
- SQL joins
- Aggregate functions
- Subqueries
- Transactions
- Indexing
- NoSQL documents
- JSON data
- Aggregation pipelines

## Testing and Verification

The project was tested using MySQL Workbench and MongoDB Compass.

Testing included table creation, data insertion, record counting, SQL queries, overdue book identification, inventory verification, MongoDB filtering, aggregation and index creation.

## Future Scope

- Web-based library management interface
- Student and administrator login
- Automated fine calculation
- Online book reservations
- Email notifications
- Integration between MySQL and MongoDB
- Interactive analytics dashboard

## Conclusion

This capstone project demonstrates the practical application of relational and non-relational database management systems.

MySQL manages structured library records, while MongoDB stores flexible book review documents.

The project provides practical experience in database design, normalization, querying, indexing, reporting and database management.

## Developer

**Pankaj Soni**

MCA – Artificial Intelligence & Machine Learning

K.R. Mangalam University

Roll Number: 2601940058

GitHub: https://github.com/TechPankajsoni

---

Developed for the Advanced Database Management Systems Capstone Project – Academic Purpose.
