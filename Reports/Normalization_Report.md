# Database Normalization Report

## Library Management System — ADBMS Capstone

**Name:** Pankaj Soni  
**Roll Number:** 2601940058  
**Course:** MCA (Artificial Intelligence & Machine Learning)  
**University:** K.R. Mangalam University

---

## 1. Introduction

Database normalization is a technique used to organize data into related tables to reduce redundancy and improve data integrity.

The Library Management System applies normalization principles to organize books, authors, categories, publishers, members, issue records, return records and fines.

## 2. Objectives of Normalization

- Reduce duplicate information.
- Improve data consistency.
- Prevent insertion anomalies.
- Prevent update anomalies.
- Prevent deletion anomalies.
- Maintain referential integrity.
- Simplify database maintenance.

## 3. Unnormalized Form (UNF)

Consider a hypothetical library table containing all information together:

| Book ID | Book Title    | Author      | Category         | Member | Issue Date |
| ------- | ------------- | ----------- | ---------------- | ------ | ---------- |
| 1       | Atomic Habits | James Clear | Self Development | Rahul  | 2026-11-01 |
| 1       | Atomic Habits | James Clear | Self Development | Priya  | 2026-11-05 |

In this design, book and author information is repeated whenever a book is issued.

An unnormalized design may also contain multiple member names or issue dates within a single field.

## 4. First Normal Form (1NF)

A table satisfies First Normal Form when:

- Each column contains atomic values.
- Repeating groups are removed.
- Each record can be uniquely identified.

### Implementation

The project uses individual columns for book titles, author identifiers, member names, issue dates and other attributes.

Each table has a primary key.

For example:

Book Table:

- book_id
- title
- author_id
- category_id
- publisher_id
- total_copies
- available_copies

Each attribute stores a single value.

## 5. Second Normal Form (2NF)

A table satisfies Second Normal Form when:

- It satisfies First Normal Form.
- Every non-key attribute depends on the complete candidate key.
- Partial dependencies are eliminated.

### Implementation

The project uses single-column primary keys in all eight tables.

For example, member_name, email, phone and registration_date depend on member_id.

Similarly, issue_date, due_date and status depend on issue_id.

This design avoids partial dependencies on the declared single-column primary keys.

## 6. Third Normal Form (3NF)

A table satisfies Third Normal Form when it satisfies 2NF and removes inappropriate transitive dependencies between non-key attributes.

### Implementation

Author, category and publisher information is stored in separate tables rather than repeatedly storing their names inside the book table.

For example:

Instead of storing author_name directly in every book record, the book table stores author_id as a foreign key.

The author table stores the corresponding author_name.

This reduces repeated author information and improves consistency.

## 7. Final Normalized Database Structure

| Table         | Primary Key  | Foreign Keys                         |
| ------------- | ------------ | ------------------------------------ |
| author        | author_id    | None                                 |
| category      | category_id  | None                                 |
| publisher     | publisher_id | None                                 |
| book          | book_id      | author_id, category_id, publisher_id |
| member        | member_id    | None                                 |
| issue_record  | issue_id     | book_id, member_id                   |
| return_record | return_id    | issue_id                             |
| fine          | fine_id      | return_id                            |

## 8. Functional Dependencies

The following functional dependencies represent the main database design:

- author_id determines author_name.
- category_id determines category_name.
- publisher_id determines publisher_name.
- book_id determines book details.
- member_id determines member details.
- issue_id determines issue details.
- return_id determines return details.
- fine_id determines fine details.

These dependencies help explain the separation of information into individual tables.

## 9. Database Relationships

| Parent Table  | Child Table   |
| ------------- | ------------- |
| author        | book          |
| category      | book          |
| publisher     | book          |
| book          | issue_record  |
| member        | issue_record  |
| issue_record  | return_record |
| return_record | fine          |

Foreign keys maintain relationships between these tables.

## 10. Insertion Anomaly

An insertion anomaly occurs when information cannot be inserted without unrelated information.

In this project, an author can be registered independently without creating a book issue record.

## 11. Update Anomaly

An update anomaly occurs when the same information must be updated in multiple records.

In this project, an author name can be updated in the author table without changing every associated book record.

## 12. Deletion Anomaly

A deletion anomaly occurs when deleting one record unintentionally removes other useful information.

Separating authors, members and books into different tables reduces this problem.

Foreign key constraints also help prevent invalid deletion operations.

## 13. Referential Integrity

Referential integrity ensures that foreign key values refer to valid parent records.

For example:

- A book must reference an existing author when an author ID is supplied.
- An issue record must reference an existing book and member when those IDs are supplied.
- A fine must reference an existing return record when a return ID is supplied.

## 14. Entity Relationship Diagram

The ER diagram was generated using the Reverse Engineer feature of MySQL Workbench.

It represents all eight relational tables, their attributes, primary keys and foreign key relationships.

The exported diagram is available inside the ER_Diagram folder.

## 15. Normalization and MongoDB

MySQL uses relational normalization to reduce data redundancy.

MongoDB stores book reviews as documents containing book titles, reviewer names, ratings and review text.

Some information is intentionally repeated in MongoDB documents for convenient retrieval.

This demonstrates the difference between relational normalization and document-oriented data modeling.

## 16. Advantages of Normalization

- Reduced data redundancy.
- Improved data integrity.
- Easier record maintenance.
- Better database organization.
- Consistent information storage.
- Reduced insertion, update and deletion anomalies.

## 17. Limitations

- Normalized databases may require multiple joins.
- Complex queries may require additional processing.
- Indexes may be required for efficient retrieval.
- Stored inventory counts require consistent updates.
- A formal verification of every functional dependency requires complete business rules.

## 18. Conclusion

The Library Management System applies the principles of First Normal Form, Second Normal Form and Third Normal Form.

Separating information into eight related tables improves database organization and reduces unnecessary duplication.

The project demonstrates how normalization, primary keys, foreign keys and database constraints contribute to reliable relational database design.

---

**Developed By:** Pankaj Soni  
**Roll Number:** 2601940058
