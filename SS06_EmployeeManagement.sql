CREATE TABLE Department (
id SERIAL PRIMARY KEY, name VARCHAR(50)
);
CREATE TABLE Employee (
id SERIAL PRIMARY KEY, full_name VARCHAR(100), department_id INT, salary NUMERIC(10,2)
);

INSERT INTO Department (name) VALUES 
('Phòng Công nghệ thông tin'),
('Phòng Nhân sự'),
('Phòng Kinh doanh'),
('Phòng Marketing'),
('Phòng Kế toán');

INSERT INTO Department (name) VALUES 
('Phòng Demo')

INSERT INTO Employee (full_name, department_id, salary) VALUES 
-- IT (department_id: 1)
('Nguyễn Văn An', 1, 25000000),
('Trần Thị Bình', 1, 35000000),
('Lê Hoàng Long', 1, 45000000),

-- Nhân sự (department_id: 2)
('Phạm Minh Tâm', 2, 15000000),
('Vũ Thị Lan', 2, 18000000),
('Đặng Văn Hùng', 2, 16500000),

-- Kinh doanh (department_id: 3)
('Bùi Tuyết Mai', 3, 22000000),
('Ngô Quốc Bảo', 3, 28000000),
('Lý Thu Thảo', 3, 24500000),

-- Marketing (department_id: 4)
('Trịnh Công Sơn', 4, 14000000),
('Hoàng Thanh Trúc', 4, 19500000),
('Đỗ Minh Quân', 4, 21000000),

-- Kế toán (department_id: 5)
('Phan Kim Liên', 5, 12000000),
('Võ Văn Kiệt', 5, 17000000),
('Nguyễn Bích Ngọc', 5, 18500000);

-- Liệt kê danh sách nhân viên cùng tên phòng ban của họ (INNER JOIN)
select e.full_name, d.name from employee e
join department d on e.department_id = d.id;

-- Tính lương trung bình của từng phòng ban, hiển thị:
-- department_name
-- avg_salary
-- Gợi ý: dùng GROUP BY và bí danh cột

select d.name as department_name, avg(e.salary) as average_salary
from department d
join employee e on d.id = e.department_id
group by d.name;

-- Hiển thị các phòng ban có lương trung bình > 10 triệu (HAVING)

select d.name as department_name, avg(e.salary) as average_salary
from department d
join employee e on d.id = e.department_id
group by d.name
having avg(e.salary) > 10000000;

-- Liệt kê phòng ban không có nhân viên nào (LEFT JOIN + WHERE employee.id IS NULL)
select d.name, e.full_name from department d
left join employee e on d.id = e.department_id
where e.id is null;