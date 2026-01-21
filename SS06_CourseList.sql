CREATE TABLE Course (
id SERIAL PRIMARY KEY,
title VARCHAR(100),
instructor VARCHAR(50),
price NUMERIC(10,2),
duration INT --số giờ học
);

INSERT INTO Course (title, instructor, price, duration) VALUES
('Truy vấn dữ liệu với SQL căn bản', 'Nguyễn Văn A', 500000.00, 20),
('Lập trình Python cho người mới bắt đầu', 'Trần Thị B', 750000.00, 35),
('Thiết kế giao diện UI/UX chuyên sâu', 'Lê Văn C', 1200000.00, 45),
('Phân tích dữ liệu với Power BI', 'Phạm Minh D', 900000.00, 30),
('Phát triển Web với ReactJS', 'Hoàng Thị E', 1500000.00, 50),
('Quản trị hệ thống Linux', 'Đặng Văn F', 850000.00, 40);

select * from course;

-- Cập nhật giá tăng 15% cho các khóa học có thời lượng trên 30 giờ
update Course set price = price * 1.15 where duration > 30;

-- Xóa khóa học có tên chứa từ khóa “Demo”
insert into course (title) values
('demo');
delete from Course where title ilike '%demo%';

-- Hiển thị các khóa học có tên chứa từ “SQL” (không phân biệt hoa thường)
select * from course where title ilike '%sql%';

-- Lấy 3 khóa học có giá nằm giữa 500,000 và 2,000,000, sắp xếp theo giá giảm dần
select * from course where price between 500000 and 2000000 order by price asc;