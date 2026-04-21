DROP DATABASE IF EXISTS db_bai4;
CREATE DATABASE db_bai4;
USE db_bai4;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    total_amount DECIMAL(15,2),
    status VARCHAR(50)
);

INSERT INTO Orders (total_amount, status) VALUES 
(150000.00, 'KHÁCH_HUY'),
(200000.00, 'SUCCESS'),
(50000.00, 'BOM_HANG'),
(120000.00, 'QUAN_DONG_CUA'),
(300000.00, 'PENDING');

-- PHÂN TÍCH SO SÁNH GIẢI PHÁP:
-- Giải pháp 1 (Dùng OR): Code bị lặp lại tên cột, dài dòng và khó bảo trì khi danh sách trạng thái tăng lên.
-- Giải pháp 2 (Dùng IN): Tối ưu nhất. Code sạch, dễ đọc và giúp SQL Engine thực hiện tìm kiếm trong tập hợp hiệu quả hơn.
-- Xử lý bẫy mảng rỗng: Nếu mảng lý do gửi xuống từ Backend bị rỗng, Backend cần chặn lại (return []) 
-- để tránh câu lệnh SQL bị lỗi Syntax: IN ().

SELECT * FROM Orders
WHERE status IN ('KHÁCH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');