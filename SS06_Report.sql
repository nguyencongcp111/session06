CREATE TABLE OldCustomers (
id SERIAL PRIMARY KEY,
name VARCHAR(100),
city VARCHAR(50)
);
CREATE TABLE NewCustomers (
id SERIAL PRIMARY KEY,
name VARCHAR(100), city VARCHAR(50)
);

INSERT INTO OldCustomers (name, city) VALUES 
('Nguyen Van A', 'Ha Noi'),
('Tran Thi B', 'Ho Chi Minh'),
('Le Van C', 'Da Nang'),
('Pham Minh D', 'Can Tho'),
('Hoang Lan E', 'Hai Phong'),
('Vu Hoang F', 'Hue'),
('Dang Van G', 'Nha Trang'),
('Bui Thi H', 'Vinh'),
('Do Minh I', 'Vung Tau'),
('Ngo Lan K', 'Da Lat'),
-- 5 bản ghi sẽ trùng với bảng NewCustomers
('Ly Van L', 'Ha Noi'),
('Chu Thi M', 'Ho Chi Minh'),
('Trinh Van N', 'Da Nang'),
('Phan Lan P', 'Can Tho'),
('Ta Minh Q', 'Hai Phong');

INSERT INTO NewCustomers (name, city) VALUES 
('Vo Van X', 'Ha Noi'),
('Diep Thi Y', 'Ho Chi Minh'),
('Quach Van Z', 'Da Nang'),
('Luong Minh R', 'Can Tho'),
('Kieu Lan S', 'Hai Phong'),
('Mac Hoang T', 'Hue'),
('Hua Van U', 'Nha Trang'),
('Dinh Thi V', 'Vinh'),
('Trieu Minh W', 'Vung Tau'),
('Thach Lan J', 'Da Lat'),
-- 5 bản ghi trùng lặp
('Ly Van L', 'Ha Noi'),
('Chu Thi M', 'Ho Chi Minh'),
('Trinh Van N', 'Da Nang'),
('Phan Lan P', 'Can Tho'),
('Ta Minh Q', 'Hai Phong');

-- Lấy danh sách tất cả khách hàng (cũ + mới) không trùng lặp (UNION)
select name from oldcustomers
union
select name from newcustomers;

-- Tìm khách hàng vừa thuộc bảng OldCustomers vừa thuộc bảng NewCustomers (INTERSECT)
select name from oldcustomers
intersect
select name from newcustomers;

-- Tính số lượng khách hàng ở từng thành phố (dùng GROUP BY city)
select city, count(name) from (
select name, city from oldcustomers
union
select name, city from newcustomers) as countcity
group by city;

-- Tìm thành phố có nhiều khách hàng nhất (dùng Subquery và MAX)
SELECT city, total_customers
FROM (
    SELECT city, COUNT(*) AS total_customers
    FROM (
        SELECT name, city FROM OldCustomers
        UNION ALL
        SELECT name, city FROM NewCustomers
    ) AS AllCustomers
    GROUP BY city
) AS CityCounts
WHERE total_customers = (
    SELECT MAX(cnt) 
    FROM (
        SELECT COUNT(*) AS cnt 
        FROM (
            SELECT city FROM OldCustomers 
            UNION ALL
            SELECT city FROM NewCustomers
        ) AS T 
        GROUP BY city
    ) AS MaxSub
);