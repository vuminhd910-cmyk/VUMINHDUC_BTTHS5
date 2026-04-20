
CREATE DATABASE IF NOT EXISTS shop;
USE shop;

CREATE TABLE orders(
    order_id INT PRIMARY KEY,
    total_amount INT,
    note varchar(50), 
    user_id INT,
    status VARCHAR(10)
); 

INSERT INTO orders (order_id, total_amount, note, user_id, status)
 VALUES
(1, 5000000, 'Đơn hàng VIP', NULL, 'PENDING'), (2, 4950000, 'Đơn hàng VIP', NULL, 'PENDING'),
(3, 4900000, 'Đơn hàng VIP', NULL, 'PENDING'), (4, 4850000, 'Đơn hàng VIP', NULL, 'PENDING'),
(5, 4800000, 'Đơn hàng VIP', NULL, 'PENDING'), (6, 4750000, 'Đơn hàng VIP', NULL, 'PENDING'),
(7, 4700000, 'Đơn hàng VIP', NULL, 'PENDING'), (8, 4650000, 'Đơn hàng VIP', NULL, 'PENDING'),
(9, 4600000, 'Đơn hàng VIP', NULL, 'PENDING'), (10, 4550000, 'Đơn hàng VIP', NULL, 'PENDING'),
(11, 4500000, 'Đơn hàng VIP', NULL, 'PENDING'), (12, 4450000, 'Đơn hàng VIP', NULL, 'PENDING'),
(13, 4400000, 'Đơn hàng VIP', NULL, 'PENDING'), (14, 4350000, 'Đơn hàng VIP', NULL, 'PENDING'),
(15, 4300000, 'Đơn hàng VIP', NULL, 'PENDING'), (16, 4250000, 'Đơn hàng VIP', NULL, 'PENDING'),
(17, 4200000, 'Đơn hàng VIP', NULL, 'PENDING'), (18, 4150000, 'Đơn hàng VIP', NULL, 'PENDING'),
(19, 4100000, 'Đơn hàng VIP', NULL, 'PENDING'), (20, 4050000, 'Đơn hàng VIP', NULL, 'PENDING');

INSERT INTO orders (order_id, total_amount, note, user_id, status)
 VALUES
(21, 3950000, 'Giao gấp nhé', 101, 'PROCESSING'), (22, 3900000, 'Giao gấp nhé', 102, 'PROCESSING'),
(23, 3850000, 'Giao gấp nhé', 103, 'PROCESSING'), (24, 3800000, 'Giao gấp nhé', 104, 'PROCESSING'),
(25, 3750000, 'Giao gấp nhé', 105, 'PROCESSING'), (26, 3700000, 'Giao gấp nhé', 106, 'PROCESSING'),
(27, 3650000, 'Giao gấp nhé', 107, 'PROCESSING'), (28, 3600000, 'Giao gấp nhé', 108, 'PROCESSING'),
(29, 3550000, 'Giao gấp nhé', 109, 'PROCESSING'), (30, 3500000, 'Giao gấp nhé', 110, 'PROCESSING'),
(31, 3450000, 'Giao gấp nhé', 111, 'PROCESSING'), (32, 3400000, 'Giao gấp nhé', 112, 'PROCESSING'),
(33, 3350000, 'Giao gấp nhé', 113, 'PROCESSING'), (34, 3300000, 'Giao gấp nhé', 114, 'PROCESSING'),
(35, 3250000, 'Giao gấp nhé', 115, 'PROCESSING'), (36, 3200000, 'Giao gấp nhé', 116, 'PROCESSING'),
(37, 3150000, 'Giao gấp nhé', 117, 'PROCESSING'), (38, 3100000, 'Giao gấp nhé', 118, 'PROCESSING'),
(39, 3050000, 'Giao gấp nhé', 119, 'PROCESSING'), (40, 3000000, 'Giao gấp nhé', 120, 'PROCESSING');

INSERT INTO orders (order_id, total_amount, note, user_id, status)
 VALUES
(41, 2950000, 'Hàng cần gấp', 201, 'SHIPPING'), (42, 2900000, 'Hàng cần gấp', 202, 'SHIPPING'),
(43, 2850000, 'Hàng cần gấp', 203, 'SHIPPING'), (44, 2800000, 'Hàng cần gấp', 204, 'SHIPPING'),
(45, 2750000, 'Hàng cần gấp', 205, 'SHIPPING'), (46, 2700000, 'Hàng cần gấp', 206, 'SHIPPING'),
(47, 2650000, 'Hàng cần gấp', 207, 'SHIPPING'), (48, 2600000, 'Hàng cần gấp', 208, 'SHIPPING'),
(49, 2550000, 'Hàng cần gấp', 209, 'SHIPPING'), (50, 2500000, 'Hàng cần gấp', 210, 'SHIPPING'),
(51, 2450000, 'Hàng cần gấp', 211, 'SHIPPING'), (52, 2400000, 'Hàng cần gấp', 212, 'SHIPPING'),
(53, 2350000, 'Hàng cần gấp', 213, 'SHIPPING'), (54, 2300000, 'Hàng cần gấp', 214, 'SHIPPING'),
(55, 2250000, 'Hàng cần gấp', 215, 'SHIPPING'), (56, 2200000, 'Hàng cần gấp', 216, 'SHIPPING'),
(57, 2150000, 'Hàng cần gấp', 217, 'SHIPPING'), (58, 2100000, 'Hàng cần gấp', 218, 'SHIPPING'),
(59, 2050000, 'Hàng cần gấp', 219, 'SHIPPING'), (60, 2000000, 'Hàng cần gấp', 220, 'SHIPPING');

INSERT INTO orders (order_id, total_amount, note, user_id, status)
 VALUES
(61, 1000000, 'Gấp nhưng quá rẻ', NULL, 'PENDING'), 
(62, 6000000, 'Gấp nhưng quá đắt', NULL, 'PENDING'), 
(63, 3000000, 'Gấp nhưng bị hủy', 301, 'CANCELLED'), 
(64, 3000000, 'Không gấp và có ID', 302, 'PENDING'); 

-- phần dữ liệu mẫu có sử dụng AI trợ giúp để thêm đủ cho chức năng phân trang vì quá dài 

SELECT *,  
    CASE 
        WHEN total_amount > 4000000 THEN 'nguy hiểm' 
        ELSE 'bình thường' 
        END AS alert_level  
FROM orders  
WHERE 
    total_amount BETWEEN 2000000 AND 5000000  
    AND (status != 'CANCELLED' OR status IS NULL)  
    AND (note LIKE '%gấp%' OR user_id IS NULL)  
ORDER BY total_amount DESC 
LIMIT 20 OFFSET 40;  