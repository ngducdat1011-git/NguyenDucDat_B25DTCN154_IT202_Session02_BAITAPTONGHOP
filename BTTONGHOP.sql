-- Mã sách: Kiểu chuỗi cố định 5 ký tự, là Khóa chính. CHAR PRIMARY KEY
-- Tên sách: Kiểu chuỗi có độ dài linh hoạt (tối đa 200 ký tự), không được để trống. VARCHAR NOT NULL
-- Số lượng: Kiểu số nguyên, phải lớn hơn hoặc bằng 0 (Sử dụng ràng buộc CHECK). INT CHECK 
-- Giá thuê: Kiểu số thập phân chính xác (ví dụ: 10,2), nếu không nhập thì mặc định là 5000. DEFAULT

CREATE DATABASE btth_session2;
USE btth_session2;
CREATE TABLE book(
	book_id CHAR(5) PRIMARY KEY,
	book_title VARCHAR(100) NOT NULL,
    book_quantity INT CHECK(book_quantity >= 0),
    book_rental_price DECIMAL(10,2) DEFAULT '5000'
);
ALTER TABLE book
	ADD COLUMN NgayNhap DATE,
    MODIFY book_title VARCHAR(200);
CREATE TABLE borrow_books(
	borrow_id INT PRIMARY KEY AUTO_INCREMENT,
	borrow_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    book_id CHAR(5),
    FOREIGN KEY (book_id) REFERENCES book(book_id)
);
ALTER TABLE book
	MODIFY book_title VARCHAR(200);


