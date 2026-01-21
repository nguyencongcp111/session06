CREATE TABLE Orders (
id SERIAL PRIMARY KEY,
customer_id INT,
order_date DATE,
total_amount NUMERIC (10,2)
);

INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(1, '2023-11-01', 150000), (2, '2023-11-02', 890000), (3, '2023-11-05', 2100000),
(1, '2023-11-10', 45000), (4, '2023-11-12', 3200000), (5, '2023-11-15', 125000),
(2, '2023-11-20', 5000000), (6, '2023-11-22', 75000), (7, '2023-12-01', 1200000),
(3, '2023-12-05', 300000), (8, '2023-12-10', 2550000), (9, '2023-12-15', 990000),
(4, '2023-12-20', 4150000), (10, '2023-12-22', 600000), (1, '2024-01-05', 1800000),
(5, '2024-01-08', 220000), (6, '2024-01-12', 3100000), (2, '2024-01-15', 155000),
(7, '2024-01-20', 880000), (8, '2024-01-25', 12000000), (3, '2024-02-01', 450000),
(9, '2024-02-05', 2150000), (10, '2024-02-10', 330000), (1, '2024-02-15', 5100000),
(4, '2024-02-20', 290000), (5, '2024-02-25', 1450000), (6, '2024-03-01', 750000),
(2, '2024-03-05', 1900000), (7, '2024-03-10', 650000), (8, '2024-03-12', 3120000);

INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(1, '2023-11-01', 150000), (2, '2023-11-02', 890000), (3, '2023-11-05', 2100000),
(1, '2023-11-10', 45000), (4, '2023-11-12', 3200000), (5, '2023-11-15', 125000),
(2, '2023-11-20', 5000000), (6, '2023-11-22', 75000), (7, '2023-12-01', 1200000),
(3, '2023-12-05', 300000), (8, '2023-12-10', 2550000), (9, '2023-12-15', 990000),
(4, '2023-12-20', 4150000), (10, '2023-12-22', 600000), (1, '2024-01-05', 1800000),
(5, '2024-01-08', 220000), (6, '2024-01-12', 3100000), (2, '2024-01-15', 155000),
(7, '2024-01-20', 880000), (8, '2024-01-25', 12000000), (3, '2024-02-01', 450000),
(9, '2024-02-05', 2150000), (10, '2024-02-10', 330000), (1, '2024-02-15', 5100000),
(4, '2024-02-20', 290000), (5, '2024-02-25', 1450000), (6, '2024-03-01', 750000),
(2, '2024-03-05', 1900000), (7, '2024-03-10', 650000), (8, '2024-03-12', 3120000);

-- Hiển thị tổng doanh thu, số đơn hàng, giá trị trung bình mỗi đơn (dùng SUM, COUNT, AVG) 
-- Đặt bí danh cột lần lượt là total_revenue, total_orders, average_order_value

select sum(total_amount) as total_revenue, count(total_amount) as total_orders, avg(total_amount) as average_order_value
from Orders;

-- Nhóm dữ liệu theo năm đặt hàng, hiển thị doanh thu từng năm (GROUP BY EXTRACT(YEAR FROM order_date))
select extract(year from order_date), sum(total_amount) from orders
group by extract(year from order_date);

-- Chỉ hiển thị các năm có doanh thu trên 50 triệu (HAVING)
select extract(year from order_date), sum(total_amount) from orders
group by extract(year from order_date)
having sum(total_amount) > 50000000;

-- Hiển thị 5 đơn hàng có giá trị cao nhất (dùng ORDER BY + LIMIT)
select * from orders
order by total_amount desc limit 5;