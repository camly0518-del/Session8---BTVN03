-- Tạo cơ sở dữ liệu thư viện
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- Bảng Books (Sách)
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    publication_year INT,
    pages INT
);

-- Bảng BorrowingRecords (Lịch sử mượn sách)
CREATE TABLE BorrowingRecords (
    record_id INT PRIMARY KEY,
    book_id INT,
    borrow_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

INSERT INTO Books (book_id, title, author, publication_year, pages) 
VALUES (1, 'To Kill a Mockingbird', 'Harper Lee', 1960, 324),
(2, '1984', 'George Orwell', 1949, 328),
(3, 'The Great Gatsby', 'F. Scott Fitzgerald', 1925, 218),
(4, 'Harry Potter and the Philosopher''s Stone', 'J.K. Rowling', 1997, 223),
(5, 'The Da Vinci Code', 'Dan Brown', 2003, 689),
(6, 'The Hunger Games', 'Suzanne Collins', 2008, 374),
(7, 'A Game of Thrones', 'George R. R. Martin', 1996, 694),
(8, 'The Fault in Our Stars', 'John Green', 2012, 313);

INSERT INTO BorrowingRecords (record_id, book_id, borrow_date) 
VALUES (101, 1, '2020-02-15'),
(102, 3, '2019-11-02'),
(103, 5, '2021-06-20'),
(104, 2, '2018-08-10'),
(105, 6, '2022-01-05'),
(106, 1, '2023-03-12'),
(107, 4, '2017-05-18'),
(108, 8, '2024-07-01');

-- COUNT – Tổng số đầu sách
SELECT COUNT(*) AS total_books
FROM Books;

-- SUM – Tổng số trang khi xếp tất cả sách chồng lên nhau
SELECT SUM(pages) AS total_pages_in_library
FROM Books;

-- AVG – Số trang trung bình mỗi cuốn sách
SELECT AVG(pages) AS average_pages_per_book
FROM Books;

-- MIN – Năm xuất bản sách cũ nhất
SELECT MIN(publication_year) AS oldest_book_year
FROM Books;

-- MAX – Năm xuất bản sách mới nhất
SELECT MAX(publication_year) AS newest_book_year
FROM Books;

-- MIN (DATE) – Ngày mượn sách đầu tiên
SELECT MIN(borrow_date) AS first_borrow_date
FROM BorrowingRecords;

-- WHERE + COUNT – Sách xuất bản sau năm 2000
SELECT COUNT(*) AS books_after_2000
FROM Books
WHERE publication_year > 2000;










