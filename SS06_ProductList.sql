CREATE TABLE Product (
id SERIAL PRIMARY KEY,
name VARCHAR(100),
category VARCHAR(50),
price NUMERIC(10,2),
stock INT
);

insert into Product (name, category, price, stock) values
('iPhone 16', 'Điện tử', 19000000, 12),
('CUKTECH 15 Ultra', 'Phụ kiện', 1500000, 36),
('Macbook Air M4', 'Điện tử', 25000000, 10),
('AirPods 4', 'Phụ kiện', 3000000, 15),
('iPad 11', 'Điện tử', 8000000, 13);

-- Hiển thị danh sách toàn bộ sản phẩm
select * from Product order by id asc;

-- Hiển thị 3 sản phẩm có giá cao nhất
select * from Product order by price desc limit 3;

-- Hiển thị các sản phẩm thuộc danh mục “Điện tử” có giá nhỏ hơn 10,000,000
select * from Product where price < 10000000 and category = 'Điện tử';

-- Sắp xếp sản phẩm theo số lượng tồn kho tăng dần
select * from Product order by stock asc;