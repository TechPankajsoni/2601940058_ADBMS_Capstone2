USE library_management;

-- Query 1: Display all books
SELECT * FROM book;


-- Query 2: Book details with author and category
SELECT
    b.book_id,
    b.title,
    a.author_name,
    c.category_name,
    p.publisher_name
FROM book b
JOIN author a ON b.author_id = a.author_id
JOIN category c ON b.category_id = c.category_id
JOIN publisher p ON b.publisher_id = p.publisher_id;


-- Query 3: Available books
SELECT title, available_copies
FROM book
WHERE available_copies > 0;


-- Query 4: Currently issued books
SELECT
    i.issue_id,
    b.title,
    m.member_name,
    i.issue_date,
    i.due_date,
    i.status
FROM issue_record i
JOIN book b ON i.book_id = b.book_id
JOIN member m ON i.member_id = m.member_id
WHERE i.status = 'Issued';


-- Query 5: Returned books
SELECT
    b.title,
    m.member_name,
    i.issue_date,
    r.return_date
FROM return_record r
JOIN issue_record i ON r.issue_id = i.issue_id
JOIN book b ON i.book_id = b.book_id
JOIN member m ON i.member_id = m.member_id;


-- Query 6: Overdue books
SELECT
    b.title,
    m.member_name,
    i.due_date,
    DATEDIFF(CURDATE(), i.due_date) AS overdue_days
FROM issue_record i
JOIN book b ON i.book_id = b.book_id
JOIN member m ON i.member_id = m.member_id
WHERE i.status = 'Issued'
AND i.due_date < CURDATE();


-- Query 7: Fine details
SELECT
    m.member_name,
    b.title,
    f.fine_amount,
    f.payment_status
FROM fine f
JOIN return_record r ON f.return_id = r.return_id
JOIN issue_record i ON r.issue_id = i.issue_id
JOIN member m ON i.member_id = m.member_id
JOIN book b ON i.book_id = b.book_id;


-- Query 8: Most popular books
SELECT
    b.title,
    COUNT(i.issue_id) AS times_issued
FROM book b
LEFT JOIN issue_record i ON b.book_id = i.book_id
GROUP BY b.book_id, b.title
ORDER BY times_issued DESC;


-- Query 9: Category-wise report
SELECT
    c.category_name,
    COUNT(b.book_id) AS total_books
FROM category c
LEFT JOIN book b ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name;


-- Query 10: Library summary report
SELECT
    (SELECT COUNT(*) FROM book) AS total_titles,
    (SELECT SUM(total_copies) FROM book) AS total_copies,
    (SELECT SUM(available_copies) FROM book) AS available_copies,
    (SELECT COUNT(*) FROM member) AS total_members,
    (SELECT COUNT(*) FROM issue_record
     WHERE status = 'Issued') AS issued_books,
    (SELECT COUNT(*) FROM return_record) AS returned_books,
    (SELECT SUM(fine_amount) FROM fine) AS total_fines;