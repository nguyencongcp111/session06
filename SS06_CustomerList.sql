CREATE TABLE Customer (
id SERIAL PRIMARY KEY,
name VARCHAR(100),
email VARCHAR(100),
phone VARCHAR(20),
points INT
);

INSERT INTO Customer (name, email, phone, points) VALUES
('Nguyễn Văn An', 'an.nguyen@example.com', '0901234567', 150),
('Trần Thị Bình', 'binh.tran@example.com', '0912345678', 200),
('Lê Văn Cường', NULL, '0923456789', 50),
('Phạm Thị Dung', 'dung.pham@example.com', '0934567890', 310),
('Hoàng Văn Em', 'em.hoang@example.com', '0945678901', 10),
('Võ Thị Phương', 'phuong.vo@example.com', '0956789012', 425),
('Đỗ Minh Tuấn', 'tuan.do@example.com', '0967890123', 95);

-- Truy vấn danh sách tên khách hàng duy nhất (DISTINCT)
select distinct name from customer;

-- Tìm các khách hàng chưa có email (IS NULL)
select * from customer where email is null;

--Hiển thị 3 khách hàng có điểm thưởng cao nhất, bỏ qua khách hàng cao điểm nhất (gợi ý: dùng OFFSET)
select * from customer order by points desc offset 1 limit 3;

-- Sắp xếp danh sách khách hàng theo tên giảm dần
select * from customer order by name desc;