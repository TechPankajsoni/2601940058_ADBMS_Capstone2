USE library_management;

-- 1. Check existing indexes
SHOW INDEX FROM book;


-- 2. Query performance BEFORE indexing
EXPLAIN
SELECT * FROM book
WHERE title = 'Atomic Habits';


-- 3. Create index on book title
CREATE INDEX idx_book_title
ON book(title);


-- 4. Query performance AFTER indexing
EXPLAIN
SELECT * FROM book
WHERE title = 'Atomic Habits';


-- 5. Create index on member name
CREATE INDEX idx_member_name
ON member(member_name);


-- 6. Create index on issue status and due date
CREATE INDEX idx_issue_status_due
ON issue_record(status, due_date);


-- 7. Display created indexes
SHOW INDEX FROM book;

SHOW INDEX FROM member;

SHOW INDEX FROM issue_record;


-- 8. Test indexed book search
SELECT * FROM book
WHERE title = 'Atomic Habits';


-- 9. Test indexed member search
SELECT * FROM member
WHERE member_name = 'Rahul Sharma';


-- 10. Test overdue book search
SELECT * FROM issue_record
WHERE status = 'Issued'
AND due_date < CURDATE();