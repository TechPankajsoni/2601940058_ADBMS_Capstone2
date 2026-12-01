# SQL and NoSQL Database Comparison

## Library Management System — ADBMS Capstone Project

**Name:** Pankaj Soni  
**Roll Number:** 2601940058  
**Course:** MCA (Artificial Intelligence & Machine Learning)  
**University:** K.R. Mangalam University

---

## 1. Introduction

Modern database management systems use different approaches to store, manage and retrieve information.

SQL databases organize information into structured relational tables.

NoSQL databases support alternative data models such as documents, key-value pairs, graphs and wide-column structures.

This project uses MySQL and MongoDB to demonstrate relational and document-oriented database management.

## 2. What is SQL?

SQL stands for Structured Query Language.

It is used to create, manipulate, retrieve and manage data in relational database management systems.

Examples of relational database systems include:

- MySQL
- PostgreSQL
- Oracle Database
- Microsoft SQL Server
- SQLite

This project uses MySQL.

## 3. What is NoSQL?

NoSQL commonly means Not Only SQL.

NoSQL databases provide alternative approaches to storing and retrieving data.

MongoDB is a document-oriented NoSQL database that stores information using BSON documents.

BSON stands for Binary JSON.

## 4. SQL Implementation in the Project

Database Name: library_management

MySQL manages structured library information.

The relational database contains eight tables.

| Table         | Purpose                             |
| ------------- | ----------------------------------- |
| author        | Stores author information           |
| category      | Stores book categories              |
| publisher     | Stores publisher information        |
| book          | Stores books and inventory          |
| member        | Stores library members              |
| issue_record  | Stores book issue transactions      |
| return_record | Stores returned book information    |
| fine          | Stores fine and payment information |

## 5. NoSQL Implementation in the Project

Database Name: library_management

Collection Name: book_reviews

MongoDB stores book reviews and ratings.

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

MongoDB automatically generates an \_id field for each imported document unless one is supplied.

## 6. SQL and NoSQL Terminology

| SQL          | MongoDB       |
| ------------ | ------------- |
| Database     | Database      |
| Table        | Collection    |
| Row          | Document      |
| Column       | Field         |
| Primary Key  | \_id          |
| JOIN         | $lookup       |
| GROUP BY     | $group        |
| WHERE        | Query Filter  |
| CREATE INDEX | createIndex() |

## 7. Detailed Comparison

| Feature            | MySQL                            | MongoDB                          |
| ------------------ | -------------------------------- | -------------------------------- |
| Database Model     | Relational                       | Document-oriented                |
| Data Storage       | Tables                           | BSON documents                   |
| Schema             | Explicit table schema            | Flexible document schema         |
| Query Language     | SQL                              | MongoDB Query Language           |
| Relationships      | Foreign keys                     | References or embedded documents |
| Normalization      | Commonly used                    | Denormalization often used       |
| Joins              | SQL JOIN                         | $lookup aggregation              |
| Primary Identifier | Primary key                      | \_id                             |
| Transactions       | Supported                        | Supported                        |
| Indexing           | Supported                        | Supported                        |
| Aggregation        | SQL functions                    | Aggregation pipeline             |
| Scaling            | Vertical and distributed options | Vertical and horizontal options  |
| Project Usage      | Library transactions             | Book reviews                     |

## 8. Data Structure Comparison

MySQL stores structured information in tables with defined columns and data types.

For example, the book table contains:

- book_id
- title
- author_id
- category_id
- publisher_id
- total_copies
- available_copies

MongoDB stores related information in documents.

A review document contains the book title, reviewer name, rating and review text together.

## 9. Schema Comparison

MySQL uses a predefined table schema.

Columns and data types are declared before inserting records.

MongoDB allows documents in a collection to contain different fields.

MongoDB also supports schema validation when required.

Flexible schema does not mean that data validation is unnecessary.

## 10. Data Insertion Comparison

### SQL Example

```sql
INSERT INTO author(author_name)
VALUES ('Example Author');
```

### MongoDB Example

```javascript
db.book_reviews.insertOne({
  book_id: 1,
  book_title: "Atomic Habits",
  member_id: 1,
  reviewer: "Example Reviewer",
  rating: 5,
  review: "Useful book.",
  review_date: "2026-12-01",
});
```

These examples demonstrate insertion syntax and are not additional records included in the final verified dataset.

## 11. Data Retrieval Comparison

### SQL

```sql
SELECT * FROM book;
```

### MongoDB

```javascript
db.book_reviews.find({});
```

SQL retrieves rows from tables.

MongoDB retrieves documents from collections.

## 12. Filtering Comparison

### SQL

```sql
SELECT *
FROM book
WHERE title = 'Atomic Habits';
```

### MongoDB

```javascript
db.book_reviews.find({
  book_title: "Atomic Habits",
});
```

Both systems support conditional data retrieval.

## 13. Comparison Operators

| Operation             | SQL | MongoDB |
| --------------------- | --- | ------- |
| Equal                 | =   | $eq     |
| Greater Than          | >   | $gt     |
| Greater Than or Equal | >=  | $gte    |
| Less Than             | <   | $lt     |
| Less Than or Equal    | <=  | $lte    |
| Not Equal             | <>  | $ne     |
| AND                   | AND | $and    |
| OR                    | OR  | $or     |

## 14. Update Operations

### SQL Example

```sql
UPDATE book
SET title = 'Updated Title'
WHERE book_id = 1;
```

### MongoDB Example

```javascript
db.book_reviews.updateOne({ book_id: 1 }, { $set: { rating: 4 } });
```

SQL updates rows using UPDATE.

MongoDB updates documents using methods such as updateOne and updateMany.

These are illustrative examples, not changes applied to the verified project data.

## 15. Delete Operations

SQL uses DELETE statements to remove rows.

MongoDB uses deleteOne and deleteMany methods to remove documents.

Both systems require appropriate filtering to avoid unintended data deletion.

## 16. Aggregation Comparison

### SQL Aggregation

```sql
SELECT COUNT(*) AS total_books,
       SUM(total_copies) AS total_copies
FROM book;
```

### MongoDB Aggregation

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

SQL commonly uses aggregate functions with GROUP BY.

MongoDB uses aggregation pipelines consisting of processing stages.

## 17. Indexing Comparison

Indexes help databases locate information efficiently.

### MySQL

```sql
CREATE INDEX idx_book_title
ON book(title);
```

### MongoDB

```javascript
db.book_reviews.createIndex({
  book_title: 1,
});
```

Both databases support indexing.

Indexes can improve read operations but require additional storage and maintenance during write operations.

## 18. Relationships and Data Integrity

MySQL supports primary keys, foreign keys and other database constraints.

These constraints help maintain relationships between books, authors, members and transactions.

MongoDB supports document references and embedded documents.

MongoDB does not automatically enforce foreign key relationships between collections in the same manner as MySQL.

The project uses corresponding book_id and member_id values in both database components.

## 19. Normalization Comparison

MySQL separates authors, categories, publishers and books into related tables.

This reduces unnecessary repetition.

MongoDB review documents include book titles and reviewer names directly.

This is an example of denormalized document storage.

Denormalization can simplify retrieval but may require additional consistency management when repeated information changes.

## 20. ACID Properties

ACID stands for:

- Atomicity
- Consistency
- Isolation
- Durability

MySQL supports ACID transactions through the InnoDB storage engine.

MongoDB also supports atomic document operations and multi-document transactions.

Therefore, it is incorrect to assume that all NoSQL databases lack transaction support.

## 21. Advantages of MySQL

- Structured data organization.
- Strong relational integrity.
- Foreign key support.
- SQL JOIN operations.
- Transaction management.
- Mature reporting capabilities.
- Suitable for structured library transactions.

## 22. Limitations of MySQL

- Schema modifications may require migrations.
- Complex relationships may require multiple joins.
- Highly variable data can be less convenient to represent.
- Scaling requirements depend on database architecture and workload.

## 23. Advantages of MongoDB

- Flexible document structure.
- Convenient storage of review text.
- JSON-like data representation.
- Aggregation pipeline support.
- Document indexing.
- Support for embedded information.
- Horizontal scaling through sharding.

## 24. Limitations of MongoDB

- References do not automatically enforce relational foreign keys.
- Repeated information may create consistency challenges.
- Poor document design can reduce performance.
- Complex cross-document relationships may require additional processing.

## 25. Why MySQL Was Selected

MySQL was selected for the structured part of the Library Management System.

Books, members, issue records, return records and fines require well-defined relationships.

MySQL provides primary keys, foreign keys, SQL queries and transactions suitable for these requirements.

## 26. Why MongoDB Was Selected

MongoDB was selected to store book reviews and ratings.

Review documents may contain variable-length text and additional fields in future versions.

MongoDB provides flexible document storage, filtering, aggregation and indexing.

## 27. Hybrid Database Architecture

The project demonstrates a hybrid database approach using two database technologies.

MySQL Component:

- Book inventory
- Author information
- Member information
- Issue transactions
- Return transactions
- Fine records

MongoDB Component:

- Book reviews
- Reviewer information
- Ratings
- Review dates

The components use corresponding identifiers.

An automated application connecting and synchronizing both databases was not demonstrated.

## 28. Actual Project Results

| Parameter                | Result |
| ------------------------ | -----: |
| MySQL Tables             |      8 |
| MySQL Records            |     36 |
| Book Titles              |      5 |
| Total Book Copies        |     39 |
| Available Copies         |     34 |
| Members                  |      5 |
| Currently Issued Books   |      5 |
| Returned Books           |      2 |
| Total Fine Amount        |  40.00 |
| MongoDB Collections      |      1 |
| MongoDB Review Documents |      5 |
| Five-Star Reviews        |      3 |
| Average Review Rating    |    4.6 |

## 29. Which Database is Better?

Neither SQL nor NoSQL is universally better.

The appropriate database depends on the requirements of the application.

MySQL is suitable for structured library transactions and relational integrity.

MongoDB is suitable for flexible document-oriented review storage.

Using both technologies demonstrates their complementary capabilities.

## 30. Conclusion

The Library Management System demonstrates practical differences between relational and NoSQL database management.

MySQL provides structured storage and relationship management.

MongoDB provides flexible document storage and aggregation capabilities.

The project provides practical experience with SQL queries, NoSQL queries, normalization, indexing and database reporting.

---

**Developed By:** Pankaj Soni  
**Roll Number:** 2601940058  
**University:** K.R. Mangalam University
