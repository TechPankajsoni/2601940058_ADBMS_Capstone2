USE library_management;

-- 1. Insert Authors
INSERT INTO author (author_name) VALUES
('James Clear'),
('Robert Kiyosaki'),
('Chetan Bhagat'),
('R.K. Narayan'),
('A.P.J. Abdul Kalam');

-- 2. Insert Categories
INSERT INTO category (category_name) VALUES
('Self Development'),
('Finance'),
('Fiction'),
('Biography'),
('Education');

-- 3. Insert Publishers
INSERT INTO publisher (publisher_name) VALUES
('Penguin Books'),
('HarperCollins'),
('Rupa Publications'),
('Oxford University Press'),
('Pearson');

-- 4. Insert Books
INSERT INTO book
(title, author_id, category_id, publisher_id,
total_copies, available_copies)
VALUES
('Atomic Habits', 1, 1, 1, 10, 8),
('Rich Dad Poor Dad', 2, 2, 2, 8, 7),
('Five Point Someone', 3, 3, 3, 6, 5),
('Malgudi Days', 4, 3, 4, 5, 5),
('Wings of Fire', 5, 4, 3, 10, 9);

-- 5. Insert Members
INSERT INTO member
(member_name, email, phone, registration_date)
VALUES
('Rahul Sharma', 'rahul@example.com', NULL, '2026-11-01'),
('Priya Singh', 'priya@example.com', NULL, '2026-11-02'),
('Aman Kumar', 'aman@example.com', NULL, '2026-11-03'),
('Neha Gupta', 'neha@example.com', NULL, '2026-11-04'),
('Rohit Verma', 'rohit@example.com', NULL, '2026-11-05');

-- 6. Insert Issue Records
INSERT INTO issue_record
(book_id, member_id, issue_date, due_date, status)
VALUES
(1, 1, '2026-11-01', '2026-11-15', 'Issued'),
(2, 2, '2026-11-05', '2026-11-19', 'Issued'),
(3, 3, '2026-11-10', '2026-11-24', 'Issued'),
(4, 4, '2026-11-01', '2026-11-15', 'Returned'),
(5, 5, '2026-11-05', '2026-11-19', 'Issued'),
(1, 3, '2026-11-25', '2026-12-09', 'Issued'),
(2, 1, '2026-11-01', '2026-11-15', 'Returned');

-- 7. Insert Return Records
INSERT INTO return_record
(issue_id, return_date)
VALUES
(4, '2026-11-18'),
(7, '2026-11-20');

-- 8. Calculate and Insert Fines
-- Fine rate: Rs. 5 per overdue day
INSERT INTO fine
(return_id, fine_amount, payment_status)
SELECT
    r.return_id,
    GREATEST(DATEDIFF(r.return_date, i.due_date), 0) * 5,
    'Pending'
FROM return_record r
JOIN issue_record i
ON r.issue_id = i.issue_id;

-- Verify Sample Data
SELECT * FROM book;
SELECT * FROM member;
SELECT * FROM issue_record;
SELECT * FROM return_record;
SELECT * FROM fine;