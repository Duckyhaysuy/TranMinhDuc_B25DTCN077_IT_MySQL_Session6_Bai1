CREATE DATABASE CURRENCY_SYSTEM;
USE CURRENCY_SYSTEM;

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR(100),
    total_price DECIMAL(15,2),
    status VARCHAR(20)
);

INSERT INTO Bookings (city, total_price, status) VALUES
('Đà Nẵng', 2000000, 'COMPLETED'),
('Đà Nẵng', 3000000, 'COMPLETED'),
('Đà Nẵng', 1500000, 'CANCELLED'),
('Nha Trang', 1000000, 'COMPLETED'),
('Nha Trang', 2000000, 'COMPLETED'),
('Nha Trang', 500000, 'PENDING'),
('Hà Nội', 4000000, 'COMPLETED'),
('Hà Nội', 1000000, 'COMPLETED'),
('Hồ Chí Minh', 5000000, 'COMPLETED'),
('Hồ Chí Minh', 2000000, 'CANCELLED');

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;

-- Code ban đầu không chạy được là do không chạy đúng thứ tự FROM => WHERE => GROUP BY => HAVING => SELECT => ORDER BY 


