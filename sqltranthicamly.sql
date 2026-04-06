-- 1) tao database: nhà hàng
DROP DATABASE IF EXISTS classy_restaurant;
CREATE DATABASE classy_restaurant;
USE classy_restaurant;
-- tao 5 bang :
CREATE TABLE dining_room(
id_room INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
name_room VARCHAR(100) NOT NULL,
quantity_slot INT NOT NULL CHECK(quantity_slot>1),
categories VARCHAR(100) NOT NULL,
status_room INT NOT NULL 
);
CREATE TABLE employees(
id_employee INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
name_employee VARCHAR(100) NOT NULL,
roles VARCHAR(100) NOT NULL,
salary_month INT NOT NULL,
age INT NOT NULL CHECK(age>18)
);
CREATE TABLE menu(
id_food INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
name_food VARCHAR(100) NOT NULL,
price_food_unit INT NOT NULL
);
CREATE TABLE customers(
id_customer INT NOT NULL PRIMARY KEY,
quantity_customer INT NOT NULL,
name_customer VARCHAR(100) NOT NULL
);
CREATE TABLE get_order_customer(
stt_id_order INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
id_room INT NOT NULL,
id_customer INT NOT NULL,
FOREIGN KEY (id_customer) REFERENCES customers(id_customer),
FOREIGN KEY (id_room) REFERENCES dining_room(id_room)
);
CREATE TABLE orders(
    id_order INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_customer INT NOT NULL,
    id_food INT NOT NULL,
    quantity_food INT NOT NULL,
    FOREIGN KEY (id_customer) REFERENCES customers(id_customer),
    FOREIGN KEY (id_food) REFERENCES menu(id_food)
);
CREATE TABLE bill(
id_bill INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
type_of_server VARCHAR(100) NOT NULL,
id_employee_make_bill INT NOT NULL,
FOREIGN KEY (id_employee_make_bill) REFERENCES employees(id_employee),
id_customer INT NOT NULL,
FOREIGN KEY (id_customer) REFERENCES customers(id_customer),
total_bill INT NOT NULL,
payment_method VARCHAR(100) NOT NULL,
date_bill DATETIME NOT NULL 
);
-- thêm thông tin:
INSERT INTO dining_room(name_room, quantity_slot,categories,status_room) VALUES (123,8,'VIP',0),(234,6,'NORMAL',0),(432,10,'VIP',0),
	(789,5,'NORMAL',0),(435,4,'VIP',0),(783,6,'VIP',0),(983,8,'VIP',0),
	(897,6,'NORMAL',0),(777,8,'VIP',0),(888,7,'VIP',0),(999,6,'VIP',0),
	(333,7,'NORMAL',0),(222,8,'NORMAL',0),(111,8,'VIP',0),(112,9,'NORMAL',0);
INSERT INTO employees(name_employee,roles,age,salary_month) VALUES ('madam','waitress',19,15000),('rick','waiter',20,15000),
	('brank','chef',30,30000),('vares','kitchen assitant',25,25000),('sinny','server',26,10000),
	('kindy','server',38,10000),('maya','waiter',28,15000),('bean','waitress',19,15000),('linda','chef',35,30000),('era','cleaner',36,10000),
	('bend','clener',24,10000),('krisk','waiter',25,15000),('era morale','waitress',20,15000),('bend','waitress',25,15000),('kendy','cleaner',24,10000),('chrice','service',23,10000),
	('anian','service',27,10000),('karat','service',23,10000),('mono','service',23,10000);
INSERT INTO menu(name_food,price_food_unit)
 VALUES ('seafood',500),('dessert',100),('water',50),
	('soup',50),('fastfood',300),('soft drink',50),('beverage',100),
    ('milktea',100),('beefsteak',500),('turkey',1000),	('vegetable',100),
    ('fruit',200),('hotpot',500),('smoothie',100),('grill fish',200);
INSERT INTO customers(id_customer,quantity_customer,name_customer) 
	VALUES(1,6,'john'),(2,5,'mary'),(3,8,'alex'),(4,4,'sophia'),(5,7,'marbain'),
	(6,1,'gerlen'),(7,7,'mickey'),(8,3,'krisk'),(9,1,'anna'),
	(10,6,'mori'),(11,1,'bill gate'),(12,1,'kakazaki'),(13,5,'frank'),
	(14,1,'jack'),(15,1,'meli');
INSERT INTO orders(id_customer,id_food,quantity_food)
	 VALUES(2,11,7),(2,10,1),(2,12,5),(2,6,7),(7,15,2),
		 (7,7,7),(7,12,5),(3,3,4),(3,2,3),(3,9,3),
		 (1,10,2),(1,7,2),(1,15,2),(4,13,2),(4,14,5),(4,5,5),
		 (5,15,2),(5,4,6),(5,14,6),(8,15,5),(8,14,4),(10,5,7),
         (10,6,1),(13,13,2),(13,15,5),(13,8,3),
		 (6,15,3),(9,9,5),(11,13,1),(12,8,6),(14,4,6),(15,3,4);
INSERT INTO get_order_customer(id_room,id_customer) VALUES (6,5),(7,3),(9,7),(4,5),(1,2),
(2,1),(15,12),(11,4),(10,10);
INSERT INTO bill(type_of_server,id_employee_make_bill,id_customer,total_bill,payment_method,date_bill)
VALUES ('dive-in',2,1,0,'credit','2026-03-22'),('take-away',5,2,0,'credit','2026-03-22'),('dive-in',3,3,0,'cash','2026-03-22'),
	('dive-in',2,4,0,'cash','2026-03-22'),('dive-in',15,5,0,'credit','2026-03-22'),
	('dive-in',2,6,0,'cash','2026-03-22'),('take-away',8,7,0,'credit','2026-03-22'),
	('dive-in',4,8,0,'credit','2026-03-22'),('dive-in',2,9,0,'cash','2026-03-22'),
	('order_online',12,10,0,'credit','2026-03-22'),('dive-in',1,11,0,'credit','2026-03-22'),
	('dive-in',3,12,0,'credit','2026-03-22'),('dive-in',2,13,0,'cash','2026-03-22'),
	('take-away',14,14,0,'cash','2026-03-22'),('order_online',2,15,0,'credit','2026-03-22');
-- tạo view in bill 
CREATE VIEW printf_bill AS
SELECT 
    b.id_bill,
    c.name_customer AS 'Guest',
    GROUP_CONCAT(m.name_food SEPARATOR ', ') AS 'Dishes',
    SUM(o.quantity_food * m.price_food_unit) AS 'Total_Bill',
    b.payment_method,
    b.date_bill
FROM bill b
JOIN customers c ON b.id_customer = c.id_customer
JOIN orders o ON o.id_customer = c.id_customer 
JOIN menu m ON o.id_food = m.id_food
GROUP BY 
    b.id_bill, 
    c.name_customer, 
    b.payment_method, 
    b.date_bill;
SELECT *FROM printf_bill;	


-- 2)bảng view các phòng khách đặt phòng
CREATE VIEW find_infor AS
SELECT g.id_room,d.name_room,c.name_customer FROM get_order_customer g
JOIN dining_room d ON g.id_room=d.id_room
JOIN customers c ON g.id_customer=c.id_customer;
SELECT *FROM find_infor;


-- 3) tìm thông tin các khách hàng đặt đồ ăn  
CREATE VIEW order_food AS 
	SELECT c.name_customer,
	GROUP_CONCAT(CONCAT(o.id_food, ': ', m.name_food) SEPARATOR ', ') AS 'Details',
	b.payment_method,
	b.type_of_server,
	SUM(o.quantity_food * m.price_food_unit) AS 'Total_Bill'
	FROM customers c
	JOIN orders o ON c.id_customer=o.id_customer
	JOIN menu m ON o.id_food=m.id_food
	JOIN bill b ON c.id_customer=b.id_customer
	GROUP BY c.name_customer,
	b.payment_method,
	b.type_of_server
	HAVING b.type_of_server = 'order_online';
SELECT *FROM order_food;


-- 4) in tổng doanh thu trong vòng một ngày của nhà hàng.
CREATE VIEW sales AS -- 
SELECT
    SUM(o.quantity_food * m.price_food_unit) AS Altogether_one_day,
    b.date_bill
FROM bill b
JOIN customers c ON b.id_customer = c.id_customer
JOIN orders o ON o.id_customer = c.id_customer 
JOIN menu m ON o.id_food = m.id_food
GROUP BY 
    b.date_bill
ORDER BY Altogether_one_day DESC;
SELECT *FROM sales;


-- 1)tạo index tìm nhân viên hướng dẫn khách hàng dẫn lên phòng ăn:
CREATE INDEX employee ON employees(name_employee);
SHOW INDEX FROM employees;


-- 2) tạo index ten khách hàng:
CREATE INDEX guest ON customers(name_customer);
SHOW INDEX FROM customers;


-- 3) tạo index cho phòng:
CREATE INDEX dinning_index ON dining_room(name_room);
SHOW INDEX FROM dining_room;


-- 4) tạo index cho ngày:
CREATE INDEX date_bill ON bill(date_bill);
SHOW INDEX FROM bill;


-- 1) tạo bảng truy vấn đặt hàng của khách:
SELECT *FROM orders;
--  tạo bảng thông tin nhân viên:
SELECT * FROM employees;
--  tạo bảng thông tin khách hàng:
SELECT *FROM customers;
--  tạo bảng cho phòng:
SELECT *FROM dining_room;
--  tạo bảng cho menu:
SELECT *FROM menu;
--  tạo bảng cho bill:
SELECT *FROM bill;


-- 2) tạo bảng tìm mức lương cao : 
SELECT name_employee,salary_month FROM employees
WHERE salary_month>15000;


-- 3) tạo truy vấn tìm thông tin khách hàng mang về:
SELECT c.name_customer ,b.type_of_server FROM customers c
JOIN bill b ON c.id_customer=b.id_customer
HAVING b.type_of_server ='take-away';


-- 4)tìm tổng lớn nhất của khách chi trong ngày hom nay:
SELECT 
    b.id_bill,
    c.name_customer AS 'Guest',
    GROUP_CONCAT(m.name_food SEPARATOR ', ') AS 'Dishes',
    SUM(o.quantity_food * m.price_food_unit) AS Total,
    b.payment_method,
    b.date_bill
	FROM bill b
	JOIN customers c ON b.id_customer = c.id_customer
	JOIN orders o ON o.id_customer = c.id_customer 
	JOIN menu m ON o.id_food = m.id_food
	GROUP BY 
    b.id_bill, 
    c.name_customer, 
    b.payment_method, 
    b.date_bill
	ORDER BY Total DESC
	LIMIT 1;
    
    
-- 5)tìm thông tin của khách hàng :
SELECT name_customer FROM customers
	WHERE name_customer='ALEX';
    
    
-- 6) tạo truy vấn tìm các phòng khách đang còn ngồi ăn 
SELECT 
	g.id_room,
	d.name_room,
	c.name_customer,
    IF(d.status_room = 1,  'empty','Đang có khách') AS 'status'
    FROM get_order_customer g
	LEFT JOIN dining_room d ON g.id_room=d.id_room
	LEFT JOIN customers c ON g.id_customer=c.id_customer;


-- 7) tạo truy vấn về các khách hàng đặt đồ ăn nhiều nhất : 
SELECT c.name_customer,
SUM(o.quantity_food) AS quantity,
GROUP_CONCAT(m.name_food SEPARATOR ', ') AS 'dish'
FROM customers c
JOIN orders o ON o.id_customer=c.id_customer
JOIN menu m ON m.id_food=o.id_food
GROUP BY c.name_customer
ORDER BY  quantity DESC
LIMIT 1;


-- 8) tạo truy vấn đếm xem có tổng bao nhiêu khách ngồi ăn tại nhà hàng trong một ngày: 
SELECT 
    IF(d.status_room = 1,  'empty','Đang có khách') AS status_action,
    COUNT(c.name_customer) AS 'count'
    FROM get_order_customer g
	LEFT JOIN dining_room d ON g.id_room=d.id_room
	LEFT JOIN customers c ON g.id_customer=c.id_customer
    GROUP BY status_action;


-- 9)tạo truy vấn tìm nhân viên tạo bill cho khách hàng 
SELECT b.id_employee_make_bill,e.name_employee,c.name_customer
FROM customers c 
JOIN bill b ON b.id_customer=c.id_customer
JOIN employees e ON b.id_employee_make_bill=e.id_employee
HAVING b.id_employee_make_bill=5; 


-- 10) tạo truy vấn thông tin về lương nhân viên cao nhất : 
SELECT *FROM employees
ORDER BY salary_month DESC
LIMIT 1 ;


-- 1) thủ tục nhân viên làm bill
DROP PROCEDURE IF EXISTS choice_room;
DELIMITER //
CREATE PROCEDURE choice_room(IN p_room INT) 
BEGIN 
	SELECT e.name_employee,
    b.id_employee_make_bill,
    c.name_customer FROM employees e
	JOIN bill b ON  b.id_employee_make_bill=e.id_employee
	JOIN customers c ON b.id_customer=c.id_customer
	WHERE b.id_employee_make_bill=p_room;
END //
DELIMITER ;
CALL choice_room(15);


-- 2) thủ tục tắng lương cho nhân viên
DROP PROCEDURE IF EXISTS salary;
DELIMITER //
CREATE PROCEDURE salary(IN percent DECIMAL(5,3))
BEGIN 
	UPDATE employees
	SET salary_month=salary_month*(1+percent/100)
    WHERE id_employee > 0;
    SELECT id_employee, name_employee, salary_month AS 'Lương mới' 
    FROM employees;
END //
DELIMITER ;
CALL salary(5);


-- 3)nhân viên phục vụ ngẫu nhiên: 
DROP PROCEDURE IF EXISTS random_waiter;
DELIMITER //
CREATE PROCEDURE random_waiter()
BEGIN
    SELECT 
        c.name_customer,
        d.name_room,
        e.name_employee
    FROM get_order_customer g
    JOIN customers c ON g.id_customer = c.id_customer
    JOIN dining_room d ON g.id_room = d.id_room
    JOIN employees e ON e.roles = 'waiter'
    ORDER BY RAND()
    LIMIT 1;
END //
DELIMITER ;
CALL random_waiter();


-- 4) thủ tục tính tiền cho khách hàng: 
DROP PROCEDURE IF EXISTS total_customer;
DELIMITER //
CREATE PROCEDURE total_customer(IN p_customer VARCHAR(100))
BEGIN 
    SELECT 
        c.name_customer AS Guest,
        SUM(o.quantity_food * m.price_food_unit) AS Total
    FROM customers c
    JOIN orders o ON c.id_customer = o.id_customer
    JOIN menu m ON o.id_food = m.id_food
    WHERE c.name_customer = p_customer
    GROUP BY c.name_customer;
END //
DELIMITER ;
CALL total_customer('frank');


-- 1)khách gọi thêm đồ ăn :
DROP TRIGGER IF EXISTS order_cus;
DELIMITER //
CREATE TRIGGER order_cus BEFORE UPDATE ON customers 
FOR EACH ROW
BEGIN
	IF NEW.name_customer='krisk' THEN 
	SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT ='tôi cần gọi thêm đồ ăn' ;
	END IF;
END //
DELIMITER ;
SHOW TRIGGERS;
UPDATE customers 
SET name_customer = 'krisk' 
WHERE id_customer = 1; 


-- 2) kích hoạt hoá đơn cho khách hàng :
DROP TRIGGER IF EXISTS dish;
DELIMITER //
CREATE TRIGGER dish 
BEFORE UPDATE ON bill
FOR EACH ROW 
BEGIN 
    DECLARE Total INT;
	SELECT 
	SUM(o.quantity_food * m.price_food_unit) INTO Total
    FROM orders o
    JOIN menu m ON o.id_food = m.id_food
    WHERE o.id_customer = NEW.id_customer;
    IF (Total=0) THEN 
	SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='ko có hoá đơn nào';
    ELSE 
    SET NEW.total_bill=Total;
    END IF;
END //
DELIMITER ;
UPDATE bill 
SET total_bill = 1  
WHERE id_customer = 3;
SELECT *FROM bill WHERE id_customer=3;
SHOW TRIGGERS;


-- 3) thăng hạng khách chi tiêu nhiêu tiền trong hôm nay la khách vip:*
DROP TRIGGER IF EXISTS ranks;
DELIMITER //
CREATE TRIGGER ranks 
AFTER UPDATE ON bill
FOR EACH ROW
BEGIN 
    DECLARE total_spent DECIMAL(10,2);
    SELECT SUM(total_bill) INTO total_spent
    FROM bill
    WHERE id_customer = NEW.id_customer;
    IF total_spent > 10000 THEN
        UPDATE customers
        SET rank_customer = 'VIP'
        WHERE id_customer = NEW.id_customer;
    END IF;
END //
DELIMITER ;
ALTER TABLE customers 
ADD COLUMN rank_customer VARCHAR(50) DEFAULT 'Normal';
UPDATE bill SET total_bill = 1 WHERE id_customer = 3;
SELECT id_customer, name_customer, rank_customer FROM customers WHERE id_customer = 3;
SHOW TRIGGERS;

  
-- 4) kích hoạt tính tiền tăng lương cho nhân viên làm tốt:  
DROP TRIGGER IF EXISTS total;
DELIMITER //
CREATE TRIGGER total  
BEFORE UPDATE ON employees 
FOR EACH ROW  
BEGIN     
  SET salary_month=salary_month*(1+10/100);
END //
DELIMITER ;
SHOW TRIGGERS ;
SELECT *FROM employees;


-- 1)sự kiện giảm giá ngày đầu khai trương:*
SET GLOBAL event_scheduler=ON;
DELIMITER //
CREATE EVENT tinh_total
ON SCHEDULE EVERY 1 DAY
STARTS CURRENT_TIMESTAMP
DO
BEGIN
    INSERT INTO daily_customer_total(name_customer, total_spent)
    SELECT 
        c.name_customer,
        SUM(o.quantity_food * m.price_food_unit) AS total
    FROM customers c
    JOIN orders o ON c.id_customer = o.id_customer
    JOIN menu m ON o.id_food = m.id_food
    GROUP BY c.name_customer;
END //
DELIMITER ;
SHOW CREATE EVENT tinh_total;
SHOW EVENTS;


-- 2)sự kiện vòng vòng may mắn tặng thưởng thêm một chai rượu cho khách
DELIMITER //
CREATE EVENT bonus
ON SCHEDULE EVERY 1 DAY
STARTS CURRENT_TIMESTAMP 
DO
BEGIN 
	UPDATE cusomers 
	SET texts='chúc mừng bn đã trúng thưởng rượu chúc khách quý ăn ngon miệng'
	WHERE id_customer=9;
END //
DELIMITER ;
SHOW EVENTS;


-- 3) sự kiện về dọn dẹp sau khi hết ca 
DELIMITER //
CREATE EVENT cleaner  
ON SCHEDULE EVERY 1 HOUR
STARTS CURRENT_TIMESTAMP
DO
BEGIN
  UPDATE dining_room
  SET name_employee='jack';
    INSERT INTO employees(name_employee,log_message, log_date) 
    VALUES ('jack','He thong da tu dong quet ban luc: ', NOW());
END //
DELIMITER ;
SHOW EVENTS;


-- 4) sự kiện đặt bàn trước
DELIMITER //
CREATE EVENT order_table ON SCHEDULE EVERY 1 DAY
STARTS '2026-03-22 00:00:00' 
ENDS '2026-03-26 23:59:59'
DO
BEGIN 
	SELECT c.name_customer,d.name_room FROM customers c
	JOIN dining_room d ON c.id_room=d.id_room
	WHERE c.name_customer='john';
	INSERT INTO customers(name_customer,id_room)
	VALUES ('join',888);
END //
DELIMITER ;
SHOW EVENTS;
SELECT * FROM customers;

-- 1) cập nhập thông tin của khách hàng:
UPDATE customers
SET name_customer='mickey_vip'
WHERE name_customer='mickey';


-- 2) cập nhật danh sách: 
UPDATE bill b 
JOIN (
     SELECT o.id_customer, SUM(o.quantity_food * m.price_food_unit) as tong 
     FROM orders o
     JOIN menu m ON o.id_food = m.id_food
     GROUP BY o.id_customer 
) o ON b.id_customer = o.id_customer 
SET b.total_bill = o.tong;
SELECT * FROM bill;


-- 3)thăng chức
UPDATE employees 
SET roles = 'server', 
    salary_month = salary_month + 2000 
WHERE name_employee = 'era';


-- 4)cập nhập thêm số lượng món ăn 
UPDATE menu 
SET quantity_food = quantity_food + 100 
WHERE name_food = 'seafood'
AND id_food > 0;


-- 1) xoá bớt món ăn khách huỷ đặt
-- Bước 1: Tắt Safe Mode (Bắt buộc để không bị lỗi 1175)


-- Bước 2: Lệnh DELETE chuẩn chỉnh
DELETE o
FROM orders o
JOIN customers c ON o.id_customer = c.id_customer
JOIN menu m ON o.id_food = m.id_food
WHERE c.name_customer = 'mary'
AND m.name_food = 'turkey';
SELECT
    c.name_customer,
    GROUP_CONCAT(m.name_food SEPARATOR ', ') AS 'dish'
FROM customers c
JOIN orders o ON o.id_customer = c.id_customer
JOIN menu m ON m.id_food = o.id_food
GROUP BY c.name_customer;


-- 2) xoá bớt thông tin khi khách rời đi : 
DELETE FROM bill 
WHERE id_customer = 9;
SELECT *FROM bill;

-- 3) xoá phòng: 
DELETE FROM dining_room 
WHERE name_room = '999';
SELECT *FROM dining_room;


-- 4) xoá nhân viên:
DELETE FROM employees 
WHERE name_employee = 'anian';
SELECT * FROM employees;









    