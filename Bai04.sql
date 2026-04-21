USE `session06`;

CREATE TABLE `Restaurants`(
	`Restaurant_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `User_Id` INT,
    `Status` VARCHAR(100),
    `total_price` FLOAT
);

INSERT INTO `Restaurants` (`User_Id`, `Status`, `total_price`)
VALUES
-- (ĐỦ ĐIỀU KIỆN: >50 completed, avg >3tr)
(1,'COMPLETED',3500000),
(1,'COMPLETED',4000000),
(1,'COMPLETED',3200000),
(1,'COMPLETED',5000000),
(1,'COMPLETED',3800000),
(1,'COMPLETED',3600000),
(1,'COMPLETED',4200000),
(1,'COMPLETED',3900000),
(1,'COMPLETED',4100000),
(1,'COMPLETED',3700000),

-- (FAIL vì avg thấp)
(2,'COMPLETED',2000000),
(2,'COMPLETED',2500000),
(2,'COMPLETED',2800000),
(2,'COMPLETED',2600000),
(2,'COMPLETED',2400000),
(2,'COMPLETED',2200000),
(2,'COMPLETED',2100000),
(2,'COMPLETED',2300000),
(2,'COMPLETED',2700000),
(2,'COMPLETED',2900000),

-- (FAIL vì ít completed)
(3,'COMPLETED',5000000),
(3,'COMPLETED',4800000),
(3,'CANCELLED',5000000),
(3,'CANCELLED',4000000),
(3,'CANCELLED',4500000),
(3,'CANCELLED',4700000),
(3,'CANCELLED',4900000),
(3,'CANCELLED',4200000),
(3,'CANCELLED',4100000),
(3,'CANCELLED',4300000),

-- (ĐỦ ĐIỀU KIỆN)
(4,'COMPLETED',3500000),
(4,'COMPLETED',3600000),
(4,'COMPLETED',3700000),
(4,'COMPLETED',3800000),
(4,'COMPLETED',3900000),
(4,'COMPLETED',4000000),
(4,'COMPLETED',4100000),
(4,'COMPLETED',4200000),
(4,'COMPLETED',4300000),
(4,'COMPLETED',4400000),

-- (FAIL vì nhiều hủy)
(5,'COMPLETED',5000000),
(5,'COMPLETED',5200000),
(5,'CANCELLED',5000000),
(5,'CANCELLED',5100000),
(5,'CANCELLED',5200000),
(5,'CANCELLED',5300000),
(5,'CANCELLED',5400000),
(5,'CANCELLED',5500000),
(5,'CANCELLED',5600000),
(5,'CANCELLED',5700000);

-- Hướng tiếp cận 01: Lọc Trễ

SELECT 	`User_Id`, 
		SUM(CASE
				WHEN `Status` = 'COMPLETED' THEN 1
                ELSE 0
			END) AS `Số lần đặt phòng thành công`,
		AVG(`total_price`) AS `Trung bình đơn hàng`
FROM `restaurants`
GROUP BY `User_Id`
HAVING `Số lần đặt phòng thành công` >=  50 AND `Trung bình đơn hàng` > 3000000;

-- Hướng tiếp cận 01: Lọc sớm - Clean Code

SELECT 	`User_Id`, 
		COUNT(`Status`) AS `Số lần đặt phòng thành công`,
		AVG(`total_price`) AS `Trung bình đơn hàng`
FROM `restaurants`
WHERE `Status` = 'COMPLETED'
GROUP BY `User_Id`
HAVING `Số lần đặt phòng thành công` >=  50 AND `Trung bình đơn hàng` > 3000000;

-- So sánh: Nếu sử dụng cách 1:
--  Database phải đọc toàn bộ bảng và
-- Nhóm cả những nhóm khác 'COMPLETED'
-- Rồi mới tính Sum và AVG
-- Cuối cùng vứt kết quả cho HAVING
--  Điều này gây ra một mớ dữ liệu rác
-- Khiến cho CPU hay ram phải lưu trữ một
-- Dữ liệu khoogn hề nhỏ

-- Nếu sử  dụng hướng giải quyết 2
-- Có Where rồi mới nhóm
-- Những trạng thái khác ngoài 'COMPLETED' sẽ bị lọc ra
-- Từ đó dữ liệu sạch hơn và CPU và Ram được tận dụng tối đa hơn

-- WHERE chạy trước GROUP BY VÀ HAVING CHẠY SAU GROUP BY
-- WHERE LỌC DATA THÔ CÒN having LỌC KHI CÓ KẾT QUẢ TỔNG HỢP