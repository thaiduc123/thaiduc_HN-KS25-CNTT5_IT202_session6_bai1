USE cntt8_session6;
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    total_price DECIMAL(15,2) NOT NULL CHECK(total_price >= 0),
    status VARCHAR(20) NOT NULL,
    booking_date DATE DEFAULT (CURRENT_DATE)
);
INSERT INTO Bookings(customer_name, city, total_price, status)
VALUES
('Nguyen Van A', 'Da Nang', 5000000, 'COMPLETED'),
('Tran Thi B', 'Nha Trang', 3000000, 'COMPLETED'),
('Le Van C', 'Da Nang', 2000000, 'PENDING'),
('Pham Thi D', 'Ha Noi', 7000000, 'COMPLETED'),
('Hoang Van E', 'Nha Trang', 1000000, 'COMPLETED');

/*
lỗi ở:
WHERE status = 'COMPLETED' AND SUM(total_price) > 0

Database không chạy câu SQL từ trên xuống dưới như mắt người đọc.
Nó thực thi theo thứ tự logic: FROM WHERE GROUP BY HAVING SELECT ORDER BY
Khi chạy đến WHERE, dữ liệu chưa được GROUP BY, nên SUM(total_price) chưa tồn tại, database chưa biết tổng doanh thu mỗi thành phố là bao nhiêu
*/
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;