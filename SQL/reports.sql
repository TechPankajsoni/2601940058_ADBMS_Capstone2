USE library_management;

-- Report 1: Book Inventory Report
SELECT
    book_id,
    title,
    total_copies,
    available_copies,
    total_copies - available_copies AS borrowed_copies
FROM book;


-- Report 2: Member Borrowing Report
SELECT
    m.member_id,
    m.member_name,
    COUNT(i.issue_id) AS total_books_borrowed
FROM member m
LEFT JOIN issue_record i
ON m.member_id = i.member_id
GROUP BY m.member_id, m.member_name;


-- Report 3: Overdue Books Report
SELECT
    m.member_name,
    b.title,
    i.issue_date,
    i.due_date,
    DATEDIFF(CURDATE(), i.due_date) AS overdue_days,
    DATEDIFF(CURDATE(), i.due_date) * 5 AS estimated_fine
FROM issue_record i
JOIN member m ON i.member_id = m.member_id
JOIN book b ON i.book_id = b.book_id
WHERE i.status = 'Issued'
AND i.due_date < CURDATE();


-- Report 4: Fine Collection Report
SELECT
    payment_status,
    COUNT(*) AS total_records,
    SUM(fine_amount) AS total_amount
FROM fine
GROUP BY payment_status;


-- Report 5: Category Wise Book Report
-- Report 5: Category Wise Book Report
SELECT
    c.category_name,
    COUNT(b.book_id) AS total_titles,
    COALESCE(SUM(b.total_copies), 0) AS total_copies,
    COALESCE(SUM(b.available_copies), 0) AS available_copies
FROM category c
LEFT JOIN book b
ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name;