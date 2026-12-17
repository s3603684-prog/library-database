
-- Library Database Project
-- PostgreSQL

-- 1. Books Table
CREATE TABLE IF NOT EXISTS Books (
    Book_ID INT PRIMARY KEY,
    Book_Name VARCHAR(100),
    Author VARCHAR(100)
);

-- 2. Members Table
CREATE TABLE IF NOT EXISTS Members (
    Member_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20)
);

-- 3. Borrowings Table
CREATE TABLE IF NOT EXISTS Borrowings (
    Borrow_ID INT PRIMARY KEY,
    Book_ID INT REFERENCES Books(Book_ID),
    Member_ID INT REFERENCES Members(Member_ID),
    Borrow_Date DATE,
    Return_Date DATE
);

-- 4. Insert Books
INSERT INTO Books VALUES
(1, 'Shazdeh Koochooloo', 'Antoine de Saint-Exupery'),
(2, 'Boof Koor', 'Sadegh Hedayat'),
(3, 'Mellat Eshgh', 'Elif Shafak')
ON CONFLICT (Book_ID) DO NOTHING;

-- 5. Insert Members
INSERT INTO Members VALUES
(1, 'Ali Rezaei', '09123456789'),
(2, 'Sara Ahmadi', '09123456780'),
(3, 'Maryam Mohammadi', '09123456781')
ON CONFLICT (Member_ID) DO NOTHING;

-- 6. Insert Borrowings
INSERT INTO Borrowings VALUES
(1, 1, 1, '2026-12-17', '2026-12-27'),
(2, 2, 2, '2026-12-17', '2026-12-25'),
(3, 3, 3, '2026-12-17', '2026-12-30')
ON CONFLICT (Borrow_ID) DO NOTHING;

-- 7. Display Library Borrowing Information
SELECT
    Members.Full_Name,
    Books.Book_Name,
    Books.Author,
    Borrowings.Borrow_Date,
    Borrowings.Return_Date
FROM Borrowings
JOIN Members
    ON Borrowings.Member_ID = Members.Member_ID
JOIN Books
    ON Borrowings.Book_ID = Books.Book_ID;
