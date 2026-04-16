create database products_db;

use products_db;

-- 1. Tạo bảng sản phẩm

CREATE TABLE PRODUCTS (
ProductID INT PRIMARY KEY,
ProductName VARCHAR(100),
Category VARCHAR(50),
OriginalPrice DECIMAL(18, 2)
);


-- 2. Chèn dữ lieu mau (Gom ca Dien tu va Thuc pham)
INSERT INTO PRODUCTS (ProductID, ProductName, Category,
OriginalPrice)
VALUES
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

-- 3. ĐOẠN CODE GÃY HÒNG DƠ LIỆU (lôi của thực tập sinh)
-- Hay phần tích xem tại sao Tên này lại làm "bay màu lợi
-- nhuận của siêu thị?"

-- UPDATE PRODUCTS
-- SET OriginalPrice = OriginalPrice * 0.9;
-- Phân tích logic
-- Vấn đề cốt lõi là thiếu mệnh đề WHERE
-- Không có WHERE thì sẽ áp dụng cho toàn bộ bảng tức là tất cả sản phầm 10.000 mặt hàng đều bị giảm 10%
 
 -- Sửa code  
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';