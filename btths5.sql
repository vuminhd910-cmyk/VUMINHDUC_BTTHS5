create database shop; 
use shop; 
CREATE TABLE orders(
	order_id INT PRIMARY KEY,
	total_amount INT,
	note TEXT,
    user_id INT,
    status varchar(10)
);
INSERT INTO orders (order_id, total_amount, note, user_id, status) VALUES
(1, 2500000, 'Giao hàng gấp trong chiều nay', 101, 'SUCCESS'), -- Thỏa mãn
(2, 4500000, NULL, NULL, 'PENDING'),                         -- Thỏa mãn (user_id NULL)
(3, 3000000, 'Khách hàng thân thiết', 102, 'CANCELLED'),     -- Bị loại (status CANCELLED)
(4, 1500000, 'Cần gấp', 103, 'SUCCESS'),                    -- Bị loại (số tiền nhỏ)
(5, 4200000, 'Đơn hàng hệ thống tự tạo', NULL, 'SUCCESS'),   -- Thỏa mãn (Alert: Nguy hiểm)
(6, 6000000, 'Gấp gấp gấp', 104, 'SUCCESS'),                -- Bị loại (số tiền quá lớn)
(7, 3500000, 'Đơn hàng bình thường', 105, 'SUCCESS');         -- Bị loại (không có chữ gấp/NULL) 

select *,  
case when total_amount > 4000000 then 'nguy hiểm' 
else 'bình thường' 
end as alert_level 
from orders 

where 
total_amount between 2000000 and 5000000 
and (status != 'CANCELLED' OR status IS NULL) 
and (note like '%gấp%' or user_id IS NULL) 

 
