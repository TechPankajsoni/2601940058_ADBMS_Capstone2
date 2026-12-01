# ADBMS CAPSTONE PROJECT

# LIBRARY MANAGEMENT SYSTEM

## Using MySQL and MongoDB

### Submitted By

**Name:** Pankaj Soni

**Roll Number:** 2601940058

**Course:** MCA (Artificial Intelligence & Machine Learning)

**Subject:** Advanced Database Management System

**University:** K.R. Mangalam University

**Academic Year:** 2026–2027

---

# Abstract

The Library Management System is a database management capstone project developed using MySQL and MongoDB.

The main objective of this project is to demonstrate how relational and non-relational databases can be used to manage different types of library information.

MySQL manages structured information such as books, authors, categories, publishers, members, issue records, return records and fines.

MongoDB manages book reviews, reviewer information and ratings using document-oriented storage.

The project implements database design, normalization, primary keys, foreign keys, SQL queries, indexing, aggregation, report generation and database testing.

The final implementation contains eight relational tables, 36 relational records and five MongoDB review documents.

---

# Table of Contents

1. Introduction
2. Problem Statement
3. Project Objectives
4. Project Scope
5. Existing System
6. Proposed System
7. Technologies Used
8. System Requirements
9. Project Methodology
10. System Architecture
11. Database Design
12. Entity Relationship Diagram
13. Database Normalization
14. MySQL Implementation
15. Sample Data Implementation
16. SQL Query Implementation
17. Indexing and Optimization
18. MongoDB Implementation
19. MongoDB Queries
20. Aggregation
21. Report Generation
22. Testing and Validation
23. Error Handling
24. SQL and NoSQL Comparison
25. Final Results
26. Project Structure
27. Advantages
28. Limitations
29. Applications
30. Future Enhancements
31. Learning Outcomes
32. Conclusion
33. References

---

## 1. Introduction

A library manages books, members, borrowing activities, return transactions and related information.

Managing these activities manually can become difficult as the number of books and members increases.

A database management system helps organize information and retrieve records efficiently.

The Library Management System was developed as an Advanced Database Management System capstone project.

It demonstrates the practical implementation of relational database concepts using MySQL and document-oriented database concepts using MongoDB.

## 2. Problem Statement

Traditional library record management may involve manual registers or disconnected spreadsheets.

These approaches can create several problems:

- Duplicate information.
- Difficulty searching books.
- Inaccurate inventory records.
- Difficulty tracking issued books.
- Difficulty identifying overdue books.
- Inconsistent fine records.
- Limited reporting capabilities.
- Difficulty maintaining book reviews.

The proposed database system addresses these problems through structured data storage, database relationships, queries and reports.

## 3. Project Objectives

- Design a relational database for library management.
- Create normalized database tables.
- Implement primary and foreign keys.
- Store book and member information.
- Manage issue and return records.
- Maintain fine information.
- Retrieve data using SQL queries.
- Generate inventory and category reports.
- Implement database indexes.
- Store book reviews using MongoDB.
- Perform MongoDB filtering and aggregation.
- Compare SQL and NoSQL databases.
- Test and document the implementation.

## 4. Project Scope

The project covers database-level implementation of a library management system.

The following modules are included:

- Author Management
- Category Management
- Publisher Management
- Book Management
- Member Management
- Issue Record Management
- Return Record Management
- Fine Management
- Book Review Management
- Database Reporting
- Database Indexing

The project does not include a complete production-ready web application or automated synchronization between MySQL and MongoDB.

## 5. Existing System

A manual library system may use paper registers to maintain records.

Disadvantages include:

- Time-consuming record retrieval.
- Repeated information.
- Human errors.
- Difficult inventory verification.
- Limited reporting.
- Difficulty maintaining large datasets.

## 6. Proposed System

The proposed system uses database technologies to manage library information.

MySQL stores structured information and maintains relationships between tables.

MongoDB stores book reviews as flexible documents.

Database queries provide access to inventory information, member details, overdue books, fines and review statistics.

## 7. Technologies Used

| Technology         | Purpose                                        |
| ------------------ | ---------------------------------------------- |
| MySQL              | Relational database management                 |
| MySQL Workbench    | SQL execution and database modeling            |
| MongoDB            | Document-oriented database                     |
| MongoDB Compass    | MongoDB graphical interface                    |
| MongoDB Shell      | NoSQL query execution                          |
| Visual Studio Code | Source code and documentation                  |
| SQL                | Relational database queries                    |
| JSON               | Review data representation                     |
| Markdown           | Project documentation                          |
| Git and GitHub     | Planned version control and project submission |

## 8. System Requirements

### Hardware Requirements

- Computer or laptop.
- Sufficient RAM to run database applications.
- Available storage for database files and documentation.

### Software Requirements

- Windows operating system.
- MySQL Server.
- MySQL Workbench.
- MongoDB Server.
- MongoDB Compass.
- Visual Studio Code.

Git may be used for repository management.

## 9. Project Methodology

The project was implemented through the following stages:

1. Requirement analysis.
2. Identification of database entities.
3. Relational database design.
4. Creation of database tables.
5. Implementation of primary and foreign keys.
6. Sample data insertion.
7. Data verification.
8. SQL query execution.
9. Database indexing.
10. MongoDB connection.
11. MongoDB collection creation.
12. JSON document import.
13. MongoDB filtering and aggregation.
14. ER diagram generation.
15. Report generation.
16. Testing.
17. Documentation.

## 10. System Architecture

The project contains two database components.

### Relational Database Component

MySQL stores:

- Books
- Authors
- Categories
- Publishers
- Members
- Issue records
- Return records
- Fine records

### Non-Relational Database Component

MongoDB stores:

- Book reviews
- Reviewer information
- Ratings
- Review dates

### Architecture Representation

```text
        Library Management System
                    |
        +-----------+-----------+
        |                       |
      MySQL                  MongoDB
        |                       |
  Relational Tables       Review Documents
        |                       |
   SQL Queries            NoSQL Queries
        |                       |
  Library Reports        Review Analytics
```

The components demonstrate complementary database approaches using corresponding identifiers.

## 11. Database Design

Database Name: library_management

The relational database contains eight tables.

### 11.1 Author Table

Purpose: Stores author information.

Attributes:

- author_id
- author_name

Primary Key: author_id

### 11.2 Category Table

Purpose: Stores book categories.

Attributes:

- category_id
- category_name

Primary Key: category_id

### 11.3 Publisher Table

Purpose: Stores publisher information.

Attributes:

- publisher_id
- publisher_name

Primary Key: publisher_id

### 11.4 Book Table

Purpose: Stores book information and inventory.

Attributes:

- book_id
- title
- author_id
- category_id
- publisher_id
- total_copies
- available_copies

Primary Key: book_id

Foreign Keys:

- author_id
- category_id
- publisher_id

### 11.5 Member Table

Purpose: Stores library member information.

Attributes:

- member_id
- member_name
- email
- phone
- registration_date

Primary Key: member_id

The email column uses a UNIQUE constraint.

### 11.6 Issue Record Table

Purpose: Stores book borrowing transactions.

Attributes:

- issue_id
- book_id
- member_id
- issue_date
- due_date
- status

Primary Key: issue_id

Foreign Keys:

- book_id
- member_id

### 11.7 Return Record Table

Purpose: Stores book return information.

Attributes:

- return_id
- issue_id
- return_date

Primary Key: return_id

Foreign Key: issue_id

### 11.8 Fine Table

Purpose: Stores fine amounts and payment information.

Attributes:

- fine_id
- return_id
- fine_amount
- payment_status

Primary Key: fine_id

Foreign Key: return_id

## 12. Entity Relationship Diagram

The ER diagram represents database entities, attributes and relationships.

The diagram was generated using the Reverse Engineer feature of MySQL Workbench.

### Database Relationships

| Parent Entity | Related Entity |
| ------------- | -------------- |
| Author        | Book           |
| Category      | Book           |
| Publisher     | Book           |
| Book          | Issue Record   |
| Member        | Issue Record   |
| Issue Record  | Return Record  |
| Return Record | Fine           |

The ER diagram and MySQL Workbench model are stored inside the ER_Diagram folder.

The relationships allow related records to be retrieved through SQL JOIN operations.

## 13. Database Normalization

Normalization organizes data to reduce unnecessary redundancy and improve consistency.

### First Normal Form

Each field contains atomic values, and records are uniquely identifiable.

### Second Normal Form

Non-key attributes depend on the complete candidate key.

The project uses individual primary keys to identify records.

### Third Normal Form

Inappropriate transitive dependencies are removed.

Author, category and publisher information is separated into individual tables.

The book table references these tables through foreign keys.

The database design demonstrates normalization principles. Complete formal verification depends on the business rules and functional dependencies.

## 14. MySQL Implementation

The database was created using SQL.

```sql
CREATE DATABASE library_management;
```

```sql
USE library_management;
```

The database.sql file contains table creation statements and database constraints.

Important SQL concepts used include:

- CREATE DATABASE
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- AUTO_INCREMENT
- UNIQUE
- NOT NULL
- VARCHAR
- INT
- DATE
- DECIMAL

## 15. Sample Data Implementation

Sample records were inserted using INSERT INTO statements.

Final verified record counts:

| Table         | Records |
| ------------- | ------: |
| author        |       5 |
| category      |       5 |
| publisher     |       5 |
| book          |       5 |
| member        |       5 |
| issue_record  |       7 |
| return_record |       2 |
| fine          |       2 |
| Total         |      36 |

The sample data is maintained in the sample_data.sql file.

## 16. SQL Query Implementation

The queries.sql file contains queries for retrieving and analyzing library information.

### Display All Books

```sql
SELECT * FROM book;
```

### Display Available Books

```sql
SELECT *
FROM book
WHERE available_copies > 0;
```

### Search Book by Title

```sql
SELECT *
FROM book
WHERE title = 'Atomic Habits';
```

### Display Issued Books

```sql
SELECT *
FROM issue_record
WHERE status = 'Issued';
```

### Display Overdue Books

```sql
SELECT *
FROM issue_record
WHERE status = 'Issued'
AND due_date < CURDATE();
```

### Display Total Fine Amount

```sql
SELECT SUM(fine_amount) AS total_fines
FROM fine;
```

### SQL Concepts Demonstrated

- SELECT
- WHERE
- JOIN
- LEFT JOIN
- GROUP BY
- COUNT
- SUM
- Subqueries
- UNION ALL
- COALESCE
- CURDATE

## 17. Indexing and Optimization

Indexes help improve data retrieval efficiency.

The indexing.sql file contains index creation and verification commands.

### Book Title Index

```sql
CREATE INDEX idx_book_title
ON book(title);
```

### Member Name Index

```sql
CREATE INDEX idx_member_name
ON member(member_name);
```

### Issue Status and Due Date Index

```sql
CREATE INDEX idx_issue_status_due
ON issue_record(status, due_date);
```

The EXPLAIN command was used to inspect query execution plans.

Indexes were successfully created and verified.

Large-scale performance benchmarking was not performed.

## 18. MongoDB Implementation

MongoDB was used to implement the book review component.

Database Name: library_management

Collection Name: book_reviews

The collection contains five review documents.

The JSON data file is stored inside the MongoDB folder.

Example Document:

```json
{
  "book_id": 1,
  "book_title": "Atomic Habits",
  "member_id": 1,
  "reviewer": "Rahul Sharma",
  "rating": 5,
  "review": "Very useful book for building good habits.",
  "review_date": "2026-11-20"
}
```

MongoDB automatically provides a unique \_id field.

## 19. MongoDB Queries

### Select Database

```javascript
use library_management
```

### Display All Reviews

```javascript
db.book_reviews.find({});
```

### Count Documents

```javascript
db.book_reviews.countDocuments({});
```

Output: 5

### Display Five-Star Reviews

```javascript
db.book_reviews.find({
  rating: 5,
});
```

Output: 3 matching documents.

### Search Review by Book Title

```javascript
db.book_reviews.find({
  book_title: "Atomic Habits",
});
```

Output: 1 matching document.

### Display Ratings Greater Than or Equal to Four

```javascript
db.book_reviews.find({
  rating: { $gte: 4 },
});
```

Output: 5 matching documents.

## 20. Aggregation

MongoDB aggregation was used to calculate review statistics.

```javascript
db.book_reviews.aggregate([
  {
    $group: {
      _id: null,
      average_rating: { $avg: "$rating" },
      total_reviews: { $sum: 1 },
    },
  },
]);
```

Actual Output:

```json
{
  "_id": null,
  "average_rating": 4.6,
  "total_reviews": 5
}
```

A book title index was also created.

```javascript
db.book_reviews.createIndex({
  book_title: 1,
});
```

The index was verified using getIndexes().

## 21. Report Generation

The reports.sql file contains SQL queries for generating library reports.

The project includes reports related to:

- Book inventory.
- Issued books.
- Overdue books.
- Fine payment status.
- Category-wise book inventory.

### Category-Wise Report

```sql
SELECT
    c.category_name,
    COUNT(b.book_id) AS total_titles,
    COALESCE(SUM(b.total_copies), 0) AS total_copies,
    COALESCE(SUM(b.available_copies), 0)
        AS available_copies
FROM category c
LEFT JOIN book b
ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name;
```

Actual Result:

| Category         | Titles | Copies | Available |
| ---------------- | -----: | -----: | --------: |
| Self Development |      1 |     10 |         8 |
| Finance          |      1 |      8 |         7 |
| Fiction          |      2 |     11 |        10 |
| Biography        |      1 |     10 |         9 |
| Education        |      0 |      0 |         0 |

COALESCE was used to replace NULL aggregate results with zero.

## 22. Testing and Validation

The project was tested using MySQL Workbench and MongoDB Compass.

Testing included:

- Database creation.
- Table verification.
- Sample data verification.
- Primary and foreign key structure inspection.
- Duplicate email rejection.
- Book search.
- Member search.
- Overdue book retrieval.
- Inventory verification.
- Fine reporting.
- Index creation.
- MongoDB document import.
- MongoDB filtering.
- MongoDB aggregation.
- ER diagram generation.

The demonstrated operations produced the recorded results.

Detailed testing information is available in Testing_Report.md.

## 23. Error Handling

### Error 1: Duplicate Entry

Error Code: 1062

Reason:

The sample data script was executed repeatedly, causing a duplicate member email.

Solution:

The unwanted additional records were identified and removed. The final record counts were verified.

### Error 2: Additional Sample Records

Some tables accepted repeated sample data because their non-key attributes did not have equivalent uniqueness constraints.

Solution:

Unwanted sample records were removed and the changes were committed.

### Error 3: NULL Values in Category Reports

The Education category had no matching book records.

SUM returned NULL.

Solution:

COALESCE was used to display zero instead of NULL.

These corrections improved the final database output and demonstrated practical database troubleshooting.

## 24. SQL and NoSQL Comparison

| Feature        | MySQL                | MongoDB                 |
| -------------- | -------------------- | ----------------------- |
| Data Model     | Relational           | Document-oriented       |
| Storage        | Tables               | Documents               |
| Schema         | Defined              | Flexible                |
| Query Language | SQL                  | MongoDB Query Language  |
| Relationships  | Foreign keys         | References or embedding |
| Indexing       | Supported            | Supported               |
| Aggregation    | Supported            | Supported               |
| Project Role   | Library transactions | Book reviews            |

MySQL was selected for structured library records.

MongoDB was selected for flexible review storage.

A detailed comparison is available in SQL_NoSQL_Comparison.md.

## 25. Final Project Results

| Parameter                    | Final Result |
| ---------------------------- | -----------: |
| MySQL Databases Used         |            1 |
| Relational Tables            |            8 |
| Total Relational Records     |           36 |
| Authors                      |            5 |
| Categories                   |            5 |
| Publishers                   |            5 |
| Book Titles                  |            5 |
| Total Book Copies            |           39 |
| Available Book Copies        |           34 |
| Registered Members           |            5 |
| Total Issue Records          |            7 |
| Currently Issued Books       |            5 |
| Returned Books               |            2 |
| Overdue Books During Testing |            4 |
| Fine Records                 |            2 |
| Total Fine Amount            |        40.00 |
| MongoDB Databases Used       |            1 |
| MongoDB Collections          |            1 |
| Review Documents             |            5 |
| Five-Star Reviews            |            3 |
| Average Rating               |          4.6 |
| Custom SQL Indexes           |            3 |
| Custom MongoDB Indexes       |            1 |

### Inventory Verification

Total Copies - Available Copies = Currently# ADBMS CAPSTONE PROJECT

# LIBRARY MANAGEMENT SYSTEM

## Using MySQL and MongoDB

### Submitted By

**Name:** Pankaj Soni

**Roll Number:** 2601940058

**Course:** MCA (Artificial Intelligence & Machine Learning)

**Subject:** Advanced Database Management System

**University:** K.R. Mangalam University

**Academic Year:** 2026–2027

---

# Abstract

The Library Management System is a database management capstone project developed using MySQL and MongoDB.

The main objective of this project is to demonstrate how relational and non-relational databases can be used to manage different types of library information.

MySQL manages structured information such as books, authors, categories, publishers, members, issue records, return records and fines.

MongoDB manages book reviews, reviewer information and ratings using document-oriented storage.

The project implements database design, normalization, primary keys, foreign keys, SQL queries, indexing, aggregation, report generation and database testing.

The final implementation contains eight relational tables, 36 relational records and five MongoDB review documents.

---

# Table of Contents

1. Introduction
2. Problem Statement
3. Project Objectives
4. Project Scope
5. Existing System
6. Proposed System
7. Technologies Used
8. System Requirements
9. Project Methodology
10. System Architecture
11. Database Design
12. Entity Relationship Diagram
13. Database Normalization
14. MySQL Implementation
15. Sample Data Implementation
16. SQL Query Implementation
17. Indexing and Optimization
18. MongoDB Implementation
19. MongoDB Queries
20. Aggregation
21. Report Generation
22. Testing and Validation
23. Error Handling
24. SQL and NoSQL Comparison
25. Final Results
26. Project Structure
27. Advantages
28. Limitations
29. Applications
30. Future Enhancements
31. Learning Outcomes
32. Conclusion
33. References

---

## 1. Introduction

A library manages books, members, borrowing activities, return transactions and related information.

Managing these activities manually can become difficult as the number of books and members increases.

A database management system helps organize information and retrieve records efficiently.

The Library Management System was developed as an Advanced Database Management System capstone project.

It demonstrates the practical implementation of relational database concepts using MySQL and document-oriented database concepts using MongoDB.

## 2. Problem Statement

Traditional library record management may involve manual registers or disconnected spreadsheets.

These approaches can create several problems:

- Duplicate information.
- Difficulty searching books.
- Inaccurate inventory records.
- Difficulty tracking issued books.
- Difficulty identifying overdue books.
- Inconsistent fine records.
- Limited reporting capabilities.
- Difficulty maintaining book reviews.

The proposed database system addresses these problems through structured data storage, database relationships, queries and reports.

## 3. Project Objectives

- Design a relational database for library management.
- Create normalized database tables.
- Implement primary and foreign keys.
- Store book and member information.
- Manage issue and return records.
- Maintain fine information.
- Retrieve data using SQL queries.
- Generate inventory and category reports.
- Implement database indexes.
- Store book reviews using MongoDB.
- Perform MongoDB filtering and aggregation.
- Compare SQL and NoSQL databases.
- Test and document the implementation.

## 4. Project Scope

The project covers database-level implementation of a library management system.

The following modules are included:

- Author Management
- Category Management
- Publisher Management
- Book Management
- Member Management
- Issue Record Management
- Return Record Management
- Fine Management
- Book Review Management
- Database Reporting
- Database Indexing

The project does not include a complete production-ready web application or automated synchronization between MySQL and MongoDB.

## 5. Existing System

A manual library system may use paper registers to maintain records.

Disadvantages include:

- Time-consuming record retrieval.
- Repeated information.
- Human errors.
- Difficult inventory verification.
- Limited reporting.
- Difficulty maintaining large datasets.

## 6. Proposed System

The proposed system uses database technologies to manage library information.

MySQL stores structured information and maintains relationships between tables.

MongoDB stores book reviews as flexible documents.

Database queries provide access to inventory information, member details, overdue books, fines and review statistics.

## 7. Technologies Used

| Technology         | Purpose                                        |
| ------------------ | ---------------------------------------------- |
| MySQL              | Relational database management                 |
| MySQL Workbench    | SQL execution and database modeling            |
| MongoDB            | Document-oriented database                     |
| MongoDB Compass    | MongoDB graphical interface                    |
| MongoDB Shell      | NoSQL query execution                          |
| Visual Studio Code | Source code and documentation                  |
| SQL                | Relational database queries                    |
| JSON               | Review data representation                     |
| Markdown           | Project documentation                          |
| Git and GitHub     | Planned version control and project submission |

## 8. System Requirements

### Hardware Requirements

- Computer or laptop.
- Sufficient RAM to run database applications.
- Available storage for database files and documentation.

### Software Requirements

- Windows operating system.
- MySQL Server.
- MySQL Workbench.
- MongoDB Server.
- MongoDB Compass.
- Visual Studio Code.

Git may be used for repository management.

## 9. Project Methodology

The project was implemented through the following stages:

1. Requirement analysis.
2. Identification of database entities.
3. Relational database design.
4. Creation of database tables.
5. Implementation of primary and foreign keys.
6. Sample data insertion.
7. Data verification.
8. SQL query execution.
9. Database indexing.
10. MongoDB connection.
11. MongoDB collection creation.
12. JSON document import.
13. MongoDB filtering and aggregation.
14. ER diagram generation.
15. Report generation.
16. Testing.
17. Documentation.

## 10. System Architecture

The project contains two database components.

### Relational Database Component

MySQL stores:

- Books
- Authors
- Categories
- Publishers
- Members
- Issue records
- Return records
- Fine records

### Non-Relational Database Component

MongoDB stores:

- Book reviews
- Reviewer information
- Ratings
- Review dates

### Architecture Representation

```text
        Library Management System
                    |
        +-----------+-----------+
        |                       |
      MySQL                  MongoDB
        |                       |
  Relational Tables       Review Documents
        |                       |
   SQL Queries            NoSQL Queries
        |                       |
  Library Reports        Review Analytics
```

The components demonstrate complementary database approaches using corresponding identifiers.

## 11. Database Design

Database Name: library_management

The relational database contains eight tables.

### 11.1 Author Table

Purpose: Stores author information.

Attributes:

- author_id
- author_name

Primary Key: author_id

### 11.2 Category Table

Purpose: Stores book categories.

Attributes:

- category_id
- category_name

Primary Key: category_id

### 11.3 Publisher Table

Purpose: Stores publisher information.

Attributes:

- publisher_id
- publisher_name

Primary Key: publisher_id

### 11.4 Book Table

Purpose: Stores book information and inventory.

Attributes:

- book_id
- title
- author_id
- category_id
- publisher_id
- total_copies
- available_copies

Primary Key: book_id

Foreign Keys:

- author_id
- category_id
- publisher_id

### 11.5 Member Table

Purpose: Stores library member information.

Attributes:

- member_id
- member_name
- email
- phone
- registration_date

Primary Key: member_id

The email column uses a UNIQUE constraint.

### 11.6 Issue Record Table

Purpose: Stores book borrowing transactions.

Attributes:

- issue_id
- book_id
- member_id
- issue_date
- due_date
- status

Primary Key: issue_id

Foreign Keys:

- book_id
- member_id

### 11.7 Return Record Table

Purpose: Stores book return information.

Attributes:

- return_id
- issue_id
- return_date

Primary Key: return_id

Foreign Key: issue_id

### 11.8 Fine Table

Purpose: Stores fine amounts and payment information.

Attributes:

- fine_id
- return_id
- fine_amount
- payment_status

Primary Key: fine_id

Foreign Key: return_id

## 12. Entity Relationship Diagram

The ER diagram represents database entities, attributes and relationships.

The diagram was generated using the Reverse Engineer feature of MySQL Workbench.

### Database Relationships

| Parent Entity | Related Entity |
| ------------- | -------------- |
| Author        | Book           |
| Category      | Book           |
| Publisher     | Book           |
| Book          | Issue Record   |
| Member        | Issue Record   |
| Issue Record  | Return Record  |
| Return Record | Fine           |

The ER diagram and MySQL Workbench model are stored inside the ER_Diagram folder.

The relationships allow related records to be retrieved through SQL JOIN operations.

## 13. Database Normalization

Normalization organizes data to reduce unnecessary redundancy and improve consistency.

### First Normal Form

Each field contains atomic values, and records are uniquely identifiable.

### Second Normal Form

Non-key attributes depend on the complete candidate key.

The project uses individual primary keys to identify records.

### Third Normal Form

Inappropriate transitive dependencies are removed.

Author, category and publisher information is separated into individual tables.

The book table references these tables through foreign keys.

The database design demonstrates normalization principles. Complete formal verification depends on the business rules and functional dependencies.

## 14. MySQL Implementation

The database was created using SQL.

```sql
CREATE DATABASE library_management;
```

```sql
USE library_management;
```

The database.sql file contains table creation statements and database constraints.

Important SQL concepts used include:

- CREATE DATABASE
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- AUTO_INCREMENT
- UNIQUE
- NOT NULL
- VARCHAR
- INT
- DATE
- DECIMAL

## 15. Sample Data Implementation

Sample records were inserted using INSERT INTO statements.

Final verified record counts:

| Table         | Records |
| ------------- | ------: |
| author        |       5 |
| category      |       5 |
| publisher     |       5 |
| book          |       5 |
| member        |       5 |
| issue_record  |       7 |
| return_record |       2 |
| fine          |       2 |
| Total         |      36 |

The sample data is maintained in the sample_data.sql file.

## 16. SQL Query Implementation

The queries.sql file contains queries for retrieving and analyzing library information.

### Display All Books

```sql
SELECT * FROM book;
```

### Display Available Books

```sql
SELECT *
FROM book
WHERE available_copies > 0;
```

### Search Book by Title

```sql
SELECT *
FROM book
WHERE title = 'Atomic Habits';
```

### Display Issued Books

```sql
SELECT *
FROM issue_record
WHERE status = 'Issued';
```

### Display Overdue Books

```sql
SELECT *
FROM issue_record
WHERE status = 'Issued'
AND due_date < CURDATE();
```

### Display Total Fine Amount

```sql
SELECT SUM(fine_amount) AS total_fines
FROM fine;
```

### SQL Concepts Demonstrated

- SELECT
- WHERE
- JOIN
- LEFT JOIN
- GROUP BY
- COUNT
- SUM
- Subqueries
- UNION ALL
- COALESCE
- CURDATE

## 17. Indexing and Optimization

Indexes help improve data retrieval efficiency.

The indexing.sql file contains index creation and verification commands.

### Book Title Index

```sql
CREATE INDEX idx_book_title
ON book(title);
```

### Member Name Index

```sql
CREATE INDEX idx_member_name
ON member(member_name);
```

### Issue Status and Due Date Index

```sql
CREATE INDEX idx_issue_status_due
ON issue_record(status, due_date);
```

The EXPLAIN command was used to inspect query execution plans.

Indexes were successfully created and verified.

Large-scale performance benchmarking was not performed.

## 18. MongoDB Implementation

MongoDB was used to implement the book review component.

Database Name: library_management

Collection Name: book_reviews

The collection contains five review documents.

The JSON data file is stored inside the MongoDB folder.

Example Document:

```json
{
  "book_id": 1,
  "book_title": "Atomic Habits",
  "member_id": 1,
  "reviewer": "Rahul Sharma",
  "rating": 5,
  "review": "Very useful book for building good habits.",
  "review_date": "2026-11-20"
}
```

MongoDB automatically provides a unique \_id field.

## 19. MongoDB Queries

### Select Database

```javascript
use library_management
```

### Display All Reviews

```javascript
db.book_reviews.find({});
```

### Count Documents

```javascript
db.book_reviews.countDocuments({});
```

Output: 5

### Display Five-Star Reviews

```javascript
db.book_reviews.find({
  rating: 5,
});
```

Output: 3 matching documents.

### Search Review by Book Title

```javascript
db.book_reviews.find({
  book_title: "Atomic Habits",
});
```

Output: 1 matching document.

### Display Ratings Greater Than or Equal to Four

```javascript
db.book_reviews.find({
  rating: { $gte: 4 },
});
```

Output: 5 matching documents.

## 20. Aggregation

MongoDB aggregation was used to calculate review statistics.

```javascript
db.book_reviews.aggregate([
  {
    $group: {
      _id: null,
      average_rating: { $avg: "$rating" },
      total_reviews: { $sum: 1 },
    },
  },
]);
```

Actual Output:

```json
{
  "_id": null,
  "average_rating": 4.6,
  "total_reviews": 5
}
```

A book title index was also created.

```javascript
db.book_reviews.createIndex({
  book_title: 1,
});
```

The index was verified using getIndexes().

## 21. Report Generation

The reports.sql file contains SQL queries for generating library reports.

The project includes reports related to:

- Book inventory.
- Issued books.
- Overdue books.
- Fine payment status.
- Category-wise book inventory.

### Category-Wise Report

```sql
SELECT
    c.category_name,
    COUNT(b.book_id) AS total_titles,
    COALESCE(SUM(b.total_copies), 0) AS total_copies,
    COALESCE(SUM(b.available_copies), 0)
        AS available_copies
FROM category c
LEFT JOIN book b
ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name;
```

Actual Result:

| Category         | Titles | Copies | Available |
| ---------------- | -----: | -----: | --------: |
| Self Development |      1 |     10 |         8 |
| Finance          |      1 |      8 |         7 |
| Fiction          |      2 |     11 |        10 |
| Biography        |      1 |     10 |         9 |
| Education        |      0 |      0 |         0 |

COALESCE was used to replace NULL aggregate results with zero.

## 22. Testing and Validation

The project was tested using MySQL Workbench and MongoDB Compass.

Testing included:

- Database creation.
- Table verification.
- Sample data verification.
- Primary and foreign key structure inspection.
- Duplicate email rejection.
- Book search.
- Member search.
- Overdue book retrieval.
- Inventory verification.
- Fine reporting.
- Index creation.
- MongoDB document import.
- MongoDB filtering.
- MongoDB aggregation.
- ER diagram generation.

The demonstrated operations produced the recorded results.

Detailed testing information is available in Testing_Report.md.

## 23. Error Handling

### Error 1: Duplicate Entry

Error Code: 1062

Reason:

The sample data script was executed repeatedly, causing a duplicate member email.

Solution:

The unwanted additional records were identified and removed. The final record counts were verified.

### Error 2: Additional Sample Records

Some tables accepted repeated sample data because their non-key attributes did not have equivalent uniqueness constraints.

Solution:

Unwanted sample records were removed and the changes were committed.

### Error 3: NULL Values in Category Reports

The Education category had no matching book records.

SUM returned NULL.

Solution:

COALESCE was used to display zero instead of NULL.

These corrections improved the final database output and demonstrated practical database troubleshooting.

## 24. SQL and NoSQL Comparison

| Feature        | MySQL                | MongoDB                 |
| -------------- | -------------------- | ----------------------- |
| Data Model     | Relational           | Document-oriented       |
| Storage        | Tables               | Documents               |
| Schema         | Defined              | Flexible                |
| Query Language | SQL                  | MongoDB Query Language  |
| Relationships  | Foreign keys         | References or embedding |
| Indexing       | Supported            | Supported               |
| Aggregation    | Supported            | Supported               |
| Project Role   | Library transactions | Book reviews            |

MySQL was selected for structured library records.

MongoDB was selected for flexible review storage.

A detailed comparison is available in SQL_NoSQL_Comparison.md.

## 25. Final Project Results

| Parameter                    | Final Result |
| ---------------------------- | -----------: |
| MySQL Databases Used         |            1 |
| Relational Tables            |            8 |
| Total Relational Records     |           36 |
| Authors                      |            5 |
| Categories                   |            5 |
| Publishers                   |            5 |
| Book Titles                  |            5 |
| Total Book Copies            |           39 |
| Available Book Copies        |           34 |
| Registered Members           |            5 |
| Total Issue Records          |            7 |
| Currently Issued Books       |            5 |
| Returned Books               |            2 |
| Overdue Books During Testing |            4 |
| Fine Records                 |            2 |
| Total Fine Amount            |        40.00 |
| MongoDB Databases Used       |            1 |
| MongoDB Collections          |            1 |
| Review Documents             |            5 |
| Five-Star Reviews            |            3 |
| Average Rating               |          4.6 |
| Custom SQL Indexes           |            3 |
| Custom MongoDB Indexes       |            1 |

### Inventory Verification

Total Copies - Available Copies = Currently Issued Copies

39 - 34 = 5

The inventory verification confirms that the available
book copies and currently issued copies are consistent.

# END OF PROJECT REPORT
