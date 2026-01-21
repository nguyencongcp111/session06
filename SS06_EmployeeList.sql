CREATE TABLE Employee (
id SERIAL PRIMARY KEY,
full_name VARCHAR(100),
department VARCHAR(50),
salary NUMERIC(10,2),
hire_date DATE
);

INSERT INTO Employee (full_name, department, salary, hire_date) VALUES
('Nguyễn Văn An', 'Phòng Kỹ thuật', 15000000.00, '2023-03-15'),
('Trần Thị Bình', 'Phòng Nhân sự', 12500000.50, '2023-08-22'),
('Lê Hoàng Nam', 'Phòng Marketing', 18000000.00, '2022-11-10'),
('Phạm Minh Đức', 'Phòng Kỹ thuật', 22000000.00, '2021-05-30'),
('Đỗ Thị Mai', 'Phòng Kế toán', 14200000.00, '2024-01-12'),
('Vũ Đình Quang', 'Phòng Kinh doanh', 16800000.75, '2022-02-14');

select * from Employee order by id asc;

update Employee set department = 'Phòng IT' where department = 'Phòng Kỹ thuật';

-- Cập nhật mức lương tăng 10% cho nhân viên thuộc phòng IT
update Employee set salary = salary * 1.1 where department = 'Phòng IT';

-- Xóa nhân viên có mức lương dưới 6,000,000
insert into Employee (full_name, department, salary, hire_date) VALUES
('Phan Lý Tâm', 'Phòng IT', 5900000, '2025-11-10');

delete from Employee where salary < 6000000;

-- Liệt kê các nhân viên có tên chứa chữ “An” (không phân biệt hoa thường)
select * from Employee where full_name ilike '%an%' order by id asc;

-- Hiển thị các nhân viên có ngày vào làm việc trong khoảng từ '2023-01-01' đến '2023-12-31'
select * from Employee where hire_date between '2023-01-01' and '2023-12-31' order by id asc;