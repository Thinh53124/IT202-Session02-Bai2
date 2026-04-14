CREATE DATABASE bai2;
USE bai2;

CREATE TABLE customers(
customer_id INT PRIMARY KEY,
full_name VARCHAR(100),
email VARCHAR(100),
age INT
);
ALTER TABLE customers
MODIFY COLUMN full_name VARCHAR(100) NOT NULL,
MODIFY COLUMN email VARCHAR(100) UNIQUE,
MODIFY COLUMN age INT CHECK(age>0) NOT NULL;

-- Phần tích: hiện đang thiếu ràng buộc của full_name email và age vì:
-- 1. 1 số khách hàng đang không có email 
-- 2. age cần bắt buộc dữ liệu nhập vì có người nhập sai tuổi (vd: -5)
-- 3. full_name đang được phép NULL và cần để  NOT NULL để xác thực thông tin khách hàng 