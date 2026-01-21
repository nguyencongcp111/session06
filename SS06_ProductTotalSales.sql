CREATE TABLE Product (
id SERIAL PRIMARY KEY,
name VARCHAR(100),
category VARCHAR(50),
price NUMERIC(10,2)
);
CREATE TABLE OrderDetail (
id SERIAL PRIMARY KEY,
order_id INT,
product_id INT,
quantity INT
);

INSERT INTO Product (name, category, price) VALUES
('iPhone 15 Pro', 'Điện tử', 28500000),
('MacBook Air M2', 'Điện tử', 24900000),
('Chuột không dây Logan', 'Phụ kiện', 450000),
('Bàn phím cơ K2', 'Phụ kiện', 1850000),
('Nồi chiên không dầu Philips', 'Gia dụng', 3200000);

INSERT INTO Product (name, category, price) VALUES
('Pin dự phòng Cuktech 15 Ultra', 'Phụ kiện', 1490000);

INSERT INTO OrderDetail (order_id, product_id, quantity) VALUES
(1, 1, 1), -- Đơn 1: 1 iPhone
(1, 3, 2), -- Đơn 1: 2 Chuột
(2, 2, 1), -- Đơn 2: 1 MacBook
(2, 4, 1), -- Đơn 2: 1 Bàn phím
(3, 5, 1), -- Đơn 3: 1 Nồi chiên
(3, 3, 1), -- Đơn 3: 1 Chuột
(4, 1, 2), -- Đơn 4: 2 iPhone
(4, 2, 1), -- Đơn 4: 1 MacBook
(4, 4, 2), -- Đơn 4: 2 Bàn phím
(5, 5, 2), -- Đơn 5: 2 Nồi chiên
(5, 3, 3), -- Đơn 5: 3 Chuột
(1, 4, 1), -- Đơn 1: thêm 1 Bàn phím
(2, 1, 1), -- Đơn 2: thêm 1 iPhone
(3, 2, 1), -- Đơn 3: thêm 1 MacBook
(5, 4, 1); -- Đơn 5: thêm 1 Bàn phím

-- Tính tổng doanh thu từng sản phẩm, hiển thị product_name, total_sales (SUM(price * quantity))
select p.name, sum(o.quantity * p.price) as total_sales from orderdetail o
join product p on o.product_id = p.id
group by p.name;

-- Tính doanh thu trung bình theo từng loại sản phẩm (GROUP BY category)
select p.category, avg(o.quantity * p.price) as avg_sales from orderdetail o
join product p on o.product_id = p.id
group by p.category;

-- Chỉ hiển thị các loại sản phẩm có doanh thu trung bình > 20 triệu (HAVING)
select p.category, avg(o.quantity * p.price) as avg_sales from orderdetail o
join product p on o.product_id = p.id
group by p.category
having avg(o.quantity * p.price) > 20000000;

-- Hiển thị tên sản phẩm có doanh thu cao hơn doanh thu trung bình toàn bộ sản phẩm (dùng Subquery)
select avg(o.quantity * p.price) as avg_sales from orderdetail o
join product p on o.product_id = p.id;

select p.name, sum(o.quantity * p.price) from product p
join orderdetail o on p.id = o.product_id
group by p.name
having sum(o.quantity * p.price) > (select avg(o.quantity * p.price) as avg_sales from orderdetail o
join product p on o.product_id = p.id);

-- Liệt kê toàn bộ sản phẩm và số lượng bán được (nếu có) – kể cả sản phẩm chưa có đơn hàng (LEFT JOIN)
select p.name, sum(o.quantity) from product p
left join orderdetail o on p.id = o.product_id
group by p.name
order by sum(o.quantity) desc;
