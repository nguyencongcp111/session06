CREATE TABLE OrderInfo (
id SERIAL PRIMARY KEY,
customer_id INT,
order_date DATE,
total NUMERIC(10,2),
status VARCHAR(20)
);

INSERT INTO OrderInfo (customer_id, order_date, total, status) VALUES
(101, '2024-03-01', 150.50, 'Completed'),
(102, '2024-03-02', 275.00, 'Pending'),
(103, '2024-03-03', 50.25, 'Shipped'),
(104, '2024-03-04', 1200.00, 'Processing'),
(105, '2024-03-05', 89.99, 'Cancelled');

-- Truy vấn các đơn hàng có tổng tiền lớn hơn 500,000
select * from OrderInfo where total > 500;

-- Truy vấn các đơn hàng có ngày đặt trong tháng 10 năm 2024
update orderinfo set order_date = '2024-10-05' where id = 5; 
select * from OrderInfo where order_date between '2024-10-01' and '2024-10-31';

-- Liệt kê các đơn hàng có trạng thái khác “Completed”
select * from OrderInfo where status <> 'Completed';

-- Lấy 2 đơn hàng mới nhất
select * from orderinfo order by order_date desc limit 2;