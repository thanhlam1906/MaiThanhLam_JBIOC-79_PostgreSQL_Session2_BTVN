INSERT INTO libary.member (fullname, email, phonenumber, birth_date, address, status_member, join_date)
VALUES
('Nguyễn Văn A', 'vana@example.com', '0901234567', '1995-03-12', 'Hà Nội', 'active', '2024-01-10'),
('Trần Thị B', 'thib@example.com', '0912345678', '1998-07-25', 'Đà Nẵng', 'active', '2024-02-05'),
('Lê Văn C', 'vanc@example.com', '0923456789', '2000-11-02', 'Hồ Chí Minh', 'inactive', '2023-12-20');

INSERT INTO libary.genres (name_genres, description)
VALUES
('Khoa học', 'Sách về khoa học tự nhiên và ứng dụng'),
('Văn học', 'Tác phẩm văn học trong và ngoài nước'),
('Công nghệ', 'Sách về CNTT, lập trình, phần mềm');

INSERT INTO libary.author (name_author, bioghraphy)
VALUES
('Nguyễn Nhật Ánh', 'Nhà văn nổi tiếng với các tác phẩm thiếu nhi'),
('Trần Minh', 'Chuyên gia CNTT, tác giả sách lập trình'),
('Phạm Hồng', 'Giảng viên đại học, nghiên cứu khoa học');

INSERT INTO libary.book ( isbn, title, published_year, publisher, total_copies, available_copies, id_genres)
VALUES
( '9786041234567', 'Cho tôi xin một vé đi tuổi thơ', '2008-2-2', 'NXB Trẻ', 10, 8, 2),
( '9786047654321', 'Lập trình PostgreSQL','2008-2-2', 'NXB Giáo dục', 5, 5, 3),
( '9786049876543', 'Vật lý đại cương', '2008-2-2', 'NXB Đại học Quốc gia', 7, 6, 1);

INSERT INTO libary.book_author (id_book, id_author)
VALUES
(1, 1),  
(2, 2), 
(3, 3);  

INSERT INTO libary.loans (id_member, loan_date, due_date, return_date)
VALUES
(1, '2025-12-20', '2026-01-05', NULL),  
(2, '2025-12-15', '2025-12-30', '2025-12-28'); 

INSERT INTO libary.loan_item (id_loan, id_member, id_book, quantity, return_quantity)
VALUES
(1, 1, 1 ,1, 0),  
(1, 2, 2 ,1, 0),  
(2, 3, 3 ,2, 2);  
