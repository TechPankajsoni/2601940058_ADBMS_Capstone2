# Testing Report

## Library Management System — ADBMS Capstone Project

**Name:** Pankaj Soni  
**Roll Number:** 2601940058  
**Course:** MCA (Artificial Intelligence & Machine Learning)  
**University:** K.R. Mangalam University  
**Subject:** Advanced Database Management System

---

## 1. Introduction

Software and database testing are important processes used to verify the correctness, reliability and functionality of a system.

The Library Management System was tested using MySQL Workbench and MongoDB Compass.

Testing focused on database creation, data insertion, relationships, SQL queries, indexing, report generation, MongoDB document operations and aggregation.

## 2. Testing Objectives

- Verify database creation.
- Verify table creation.
- Check primary and foreign key relationships.
- Validate sample data.
- Identify duplicate records.
- Verify SQL queries.
- Test database indexing.
- Verify book issue and return records.
- Validate fine calculations and reports.
- Test MongoDB document retrieval.
- Verify aggregation results.

## 3. Testing Environment

| Component           | Technology         |
| ------------------- | ------------------ |
| Operating System    | Windows            |
| Relational Database | MySQL 8.0          |
| SQL Interface       | MySQL Workbench    |
| NoSQL Database      | MongoDB            |
| NoSQL Interface     | MongoDB Compass    |
| Command Interface   | MongoDB Shell      |
| Code Editor         | Visual Studio Code |
| Documentation       | Markdown           |
| Data Format         | SQL and JSON       |

## 4. Database Creation Testing

Database Name: library_management

The database was created in MySQL Workbench.

Eight relational tables were created.

| Table         | Status |
| ------------- | ------ |
| author        | Pass   |
| category      | Pass   |
| publisher     | Pass   |
| book          | Pass   |
| member        | Pass   |
| issue_record  | Pass   |
| return_record | Pass   |
| fine          | Pass   |

Result: All eight tables were available for querying and ER diagram generation.

## 5. Sample Data Verification

The sample data was inserted using SQL INSERT statements.

The final record counts were verified using COUNT and UNION ALL.

| Table         | Total Records | Status |
| ------------- | ------------: | ------ |
| Author        |             5 | Pass   |
| Category      |             5 | Pass   |
| Publisher     |             5 | Pass   |
| Book          |             5 | Pass   |
| Member        |             5 | Pass   |
| Issue Record  |             7 | Pass   |
| Return Record |             2 | Pass   |
| Fine          |             2 | Pass   |
| Total         |            36 | Pass   |

Result: The final database contained 36 relational records.

## 6. Primary Key Testing

Primary keys uniquely identify records in database tables.

Each relational table contains an individual primary key.

Examples:

- author_id
- category_id
- publisher_id
- book_id
- member_id
- issue_id
- return_id
- fine_id

Primary keys were inspected through the database structure and generated ER diagram.

Result: Primary key definitions were present in all eight tables.

## 7. Foreign Key Testing

Foreign keys establish relationships between tables.

The following relationships were inspected:

| Parent Table  | Child Table   |
| ------------- | ------------- |
| author        | book          |
| category      | book          |
| publisher     | book          |
| book          | issue_record  |
| member        | issue_record  |
| issue_record  | return_record |
| return_record | fine          |

The relationships were displayed in the MySQL Workbench EER diagram.

Result: Relationship structure verified. Separate invalid foreign key insertion tests were not recorded.

## 8. Duplicate Entry Testing

During testing, the sample data script was executed more than once.

MySQL returned the following error:

Error Code: 1062

Duplicate entry 'rahul@example.com' for key 'member.email'

Reason:

The email column contains a UNIQUE constraint. Therefore, MySQL rejected the duplicate member email.

However, tables without equivalent uniqueness constraints accepted additional records.

Corrective Action:

- Inspected table record counts.
- Identified additional records.
- Removed unwanted duplicate sample records.
- Committed the changes.
- Executed the verification query again.

Final Result:

Author, category, publisher, book and member tables each contained five records.

Status: Duplicate email protection verified and unwanted sample records removed.

## 9. Book Search Testing

SQL Query:

```sql
SELECT *
FROM book
WHERE title = 'Atomic Habits';
```

Expected Result:

The matching book should be displayed.

Actual Result:

One matching record was returned.

Status: Pass.

## 10. Member Search Testing

SQL Query:

```sql
SELECT *
FROM member
WHERE member_name = 'Rahul Sharma';
```

Expected Result:

The matching member should be displayed.

Actual Result:

One matching member record was returned.

Status: Pass.

## 11. Overdue Book Testing

SQL Query:

```sql
SELECT *
FROM issue_record
WHERE status = 'Issued'
AND due_date < CURDATE();
```

Expected Result:

Books that have not been returned and whose due dates have passed should be displayed.

Actual Result:

Four overdue issue records were returned during testing on 1 December 2026.

Status: Pass.

Note: The number of overdue records may change depending on the current date.

## 12. Book Inventory Testing

The inventory report was executed to verify total and available book copies.

| Parameter              | Actual Result |
| ---------------------- | ------------: |
| Total Book Titles      |             5 |
| Total Book Copies      |            39 |
| Available Copies       |            34 |
| Currently Issued Books |             5 |
| Returned Books         |             2 |

Inventory verification:

39 - 34 = 5

The difference between total and available copies matched the number of currently issued books.

Status: Pass.

## 13. Fine Report Testing

The fine report was executed to retrieve fine records and total fine amounts.

SQL Query:

```sql
SELECT SUM(fine_amount) AS total_fines
FROM fine;
```

Actual Result:

Total Fine Amount: 40.00

Total Fine Records: 2

Status: Pass.

This test verifies the stored fine total. It does not independently verify every fine calculation rule.

## 14. Category-Wise Report Testing

The category-wise report was generated using LEFT JOIN, COUNT, SUM and GROUP BY.

| Category         | Titles | Total Copies | Available Copies |
| ---------------- | -----: | -----------: | ---------------: |
| Self Development |      1 |           10 |                8 |
| Finance          |      1 |            8 |                7 |
| Fiction          |      2 |           11 |               10 |
| Biography        |      1 |           10 |                9 |
| Education        |      0 |            0 |                0 |
| Total            |      5 |           39 |               34 |

Initially, the Education category displayed NULL for total copies and available copies because it had no matching book records.

The query was improved using COALESCE.

```sql
COALESCE(SUM(b.total_copies), 0)
```

```sql
COALESCE(SUM(b.available_copies), 0)
```

The improved query displayed zero instead of NULL.

Status: Pass.

## 15. SQL Indexing Testing

Indexes were created to support efficient data retrieval.

```sql
CREATE INDEX idx_book_title
ON book(title);
```

```sql
CREATE INDEX idx_member_name
ON member(member_name);
```

```sql
CREATE INDEX idx_issue_status_due
ON issue_record(status, due_date);
```

The indexes were verified using:

```sql
SHOW INDEX FROM book;
SHOW INDEX FROM member;
SHOW INDEX FROM issue_record;
```

| Index                | Purpose             | Status  |
| -------------------- | ------------------- | ------- |
| idx_book_title       | Book search         | Created |
| idx_member_name      | Member search       | Created |
| idx_issue_status_due | Overdue book search | Created |

Result: Index creation and verification were successful.

## 16. Query Execution Plan Testing

The EXPLAIN command was used to inspect the book search query.

```sql
EXPLAIN
SELECT *
FROM book
WHERE title = 'Atomic Habits';
```

The query execution plan was inspected before and after index creation.

EXPLAIN helps identify access methods, possible indexes and estimated rows examined.

Status: Execution plan commands completed successfully.

A measurable performance improvement was not established because the dataset was small.

## 17. MongoDB Connection Testing

MongoDB Compass was connected successfully.

Database Name: library_management

Collection Name: book_reviews

Expected Result:

MongoDB should establish a connection and allow collection creation.

Actual Result:

Connection and collection creation were successful.

Status: Pass.

## 18. MongoDB Document Import Testing

The book_reviews.json file was imported into MongoDB Compass.

The collection stores:

- book_id
- book_title
- member_id
- reviewer
- rating
- review
- review_date

Verification Command:

```javascript
db.book_reviews.countDocuments({});
```

Actual Result:

5

Status: Pass.

## 19. MongoDB Rating Filter Testing

Filter:

```json
{ "rating": 5 }
```

Expected Result:

Only documents with a rating of five should be displayed.

Actual Result:

Three matching documents were returned.

Status: Pass.

## 20. MongoDB Book Title Filter Testing

Filter:

```json
{ "book_title": "Atomic Habits" }
```

Actual Result:

One matching document was returned.

Status: Pass.

## 21. MongoDB Comparison Operator Testing

Filter:

```json
{ "rating": { "$gte": 4 } }
```

The $gte operator means greater than or equal to.

Actual Result:

Five matching documents were returned.

Status: Pass.

## 22. MongoDB Aggregation Testing

Aggregation Query:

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

Result:

- Average Rating: 4.6
- Total Reviews: 5

Status: Pass.

## 23. MongoDB Index Testing

Command:

```javascript
db.book_reviews.createIndex({ book_title: 1 });
```

Verification:

```javascript
db.book_reviews.getIndexes();
```

Indexes returned:

- _id_
- book_title_1

Status: Pass.

## 24. ER Diagram Testing

The ER diagram was generated using the Reverse Engineer feature of MySQL Workbench.

The diagram contained all eight relational tables and their relationships.

The model was saved and the diagram was exported.

Status: Pass.

## 25. Final Testing Summary

| Test ID | Test Description                 | Result |
| ------- | -------------------------------- | ------ |
| TC01    | Database creation                | Pass   |
| TC02    | Eight table creation             | Pass   |
| TC03    | Sample data verification         | Pass   |
| TC04    | Primary key inspection           | Pass   |
| TC05    | Foreign key structure inspection | Pass   |
| TC06    | Duplicate email rejection        | Pass   |
| TC07    | Book search                      | Pass   |
| TC08    | Member search                    | Pass   |
| TC09    | Overdue book retrieval           | Pass   |
| TC10    | Inventory verification           | Pass   |
| TC11    | Fine report                      | Pass   |
| TC12    | Category report                  | Pass   |
| TC13    | NULL handling                    | Pass   |
| TC14    | SQL index creation               | Pass   |
| TC15    | EXPLAIN execution                | Pass   |
| TC16    | MongoDB connection               | Pass   |
| TC17    | JSON document import             | Pass   |
| TC18    | Rating filter                    | Pass   |
| TC19    | Book title filter                | Pass   |
| TC20    | Comparison operator              | Pass   |
| TC21    | MongoDB aggregation              | Pass   |
| TC22    | MongoDB index creation           | Pass   |
| TC23    | ER diagram generation            | Pass   |

## 26. Testing Limitations

- Testing was performed using a small sample dataset.
- Large-scale performance testing was not performed.
- Concurrent user operations were not tested.
- Automated application-level testing was not implemented.
- Full security and recovery testing was outside the demonstrated scope.
- Invalid foreign key insertion tests were not separately documented.

## 27. Conclusion

The Library Management System successfully demonstrated relational database operations and NoSQL document operations.

SQL queries, inventory reports, indexes, MongoDB filters and aggregation produced the recorded results.

Duplicate sample records were corrected, and the final database was verified.

The project demonstrates practical implementation of important Advanced Database Management System concepts.

---

**Developed By:** Pankaj Soni  
**Roll Number:** 2601940058  
**University:** K.R. Mangalam University
