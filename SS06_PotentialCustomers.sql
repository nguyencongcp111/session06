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

CREATE TABLE Customer (
id SERIAL PRIMARY KEY, name VARCHAR(100)
);

insert into customer (name) values
('An'), ('Bình'), ('Cường'), ('Dung'), ('Em'), ('Gia'), ('Hưng'), ('Khánh'), ('Lâm'), ('Minh');
insert into customer (name) values
('Nam'), ('Phương');

-- Hiển thị tên khách hàng và tổng tiền đã mua, sắp xếp theo tổng tiền giảm dần
select c.name, sum(o.total_amount) from orders o
join customer c on o.customer_id = c.id
group by c.name
order by sum(o.total_amount) desc;

-- Liệt kê khách hàng chưa từng mua hàng (LEFT JOIN + IS NULL)
select c.name from customer c
left join orders o on c.id = o.customer_id 
group by c.name, o.id
having o.id is null;

-- Hiển thị khách hàng có tổng chi tiêu > trung bình của toàn bộ khách hàng (dùng Subquery trong HAVING)
select c.name, sum(o.total_amount) from customer c
join orders o on c.id = o.customer_id
group by c.name
having sum(o.total_amount) > (select avg(o.total_amount) from orders o);