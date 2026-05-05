CREATE DATABASE IF NOT EXISTS OrderManagement;
USE OrderManagement;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    status VARCHAR(20), 
    reason VARCHAR(50), 
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Orders (customer_name, status, reason) VALUES
('Nguyen Van A', 'FAILED', 'KHACH_HUY'),
('Tran Thi B', 'FAILED', 'BOM_HANG'),
('Le Van C', 'SUCCESS', NULL),
('Pham Van D', 'FAILED', 'QUAN_DONG_CUA'),
('Hoang Thi E', 'FAILED', 'KHONG_CO_TAI_XE'),
('Doan Van F', 'FAILED', 'LY_DO_KHAC');

SELECT * FROM Orders 
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');