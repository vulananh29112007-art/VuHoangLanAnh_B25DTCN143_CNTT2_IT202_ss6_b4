CREATE DATABASE customer_system;
USE customer_system;

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    hotel_id INT,
    status VARCHAR(20),
    total_price INT
);

INSERT INTO Bookings (booking_id, hotel_id, status, total_price) VALUES

(1, 1, 'COMPLETED', 4000000),
(2, 1, 'COMPLETED', 3500000),
(3, 1, 'COMPLETED', 5000000),
(4, 1, 'COMPLETED', 3200000),
(5, 1, 'COMPLETED', 4500000),
(6, 1, 'CANCELLED', 6000000),
(7, 2, 'COMPLETED', 1000000),
(8, 2, 'COMPLETED', 2000000),
(9, 2, 'COMPLETED', 1500000),
(10, 2, 'COMPLETED', 2500000),
(11, 2, 'COMPLETED', 2000000),
(12, 3, 'COMPLETED', 5000000),
(13, 3, 'COMPLETED', 6000000),
(14, 3, 'COMPLETED', 7000000),
(15, 4, 'COMPLETED', 4000000),
(16, 4, 'COMPLETED', 4000000),
(17, 4, 'COMPLETED', 4000000),
(18, 4, 'COMPLETED', 4000000),
(19, 4, 'COMPLETED', 4000000),
(20, 4, 'CANCELLED', 10000000),
(21, 4, 'CANCELLED', 10000000);

SELECT 
    hotel_id,
    COUNT(*) AS total_completed,
    AVG(total_price) AS avg_revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 5
    AND AVG(total_price) > 3000000;






