create database BTVN_SS3;
use BTVN_SS3;

-- 1. Cầu trúc bảng ban đầu
CREATE TABLE SHIPPERS (
	ShipperID INT PRIMARY KEY IDENTITY(1,1),
	ShipperName VARCHAR(255),
	Phone VARCHAR(20)
);

-- 2. DÒNG LỆNH LÔI 1: Hệ thống báo "Syntax Error"
-- INSERT INTO SHIPPERS (ShipperName, Phone)
-- VALUES ('Giao Hang Nhanh, '0901234567');
-- Dấu nháy đơn ị thiếu ở sau "Giao Hang Nhanh"
-- Sau khi sửa:
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Giao Hang Nhanh', '0901234567');

-- 3. DÒNG LỆNH LÔI 2: Hệ thống chạy được nhưng dữ liệu bị "Kẹt" (Thiếu thông tin)
INSERT INTO SHIPPERS
VALUES ('Viettel Post' );
-- Cột Phone bị NULL trong trường hợp này vì khi không liệt kê tên cột sau INSERT INTO SHIPPERS, SQL mặc định phải nhập đầy đủ và đúng thứ tự tất cả các cột. Vì chỉ nhập một giá trị, hệ thống sẽ cố khớp 'Viettel Post' vào cột đầu tiên (ShipperName) và để cột Phone bị NULL (trống không). Đây là lý do tại sao số điện thoại bị mất tích mà hệ thống không báo lỗi.
-- Sửa:
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Viettel Post', '0987654321');