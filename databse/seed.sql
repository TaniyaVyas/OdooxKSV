USE vendor_bridge;

-- Run after schema_complete.sql

-- Vendors
INSERT INTO vendors (name,email,phone,status,rating,payment_terms) VALUES
('Dell Technologies','sales@dell.com','9876543210','active',4.80,'NET30'),
('HP India','sales@hp.com','9876543211','active',4.60,'NET30'),
('Lenovo India','sales@lenovo.com','9876543212','active',4.70,'NET30'),
('Asus India','sales@asus.com','9876543213','active',4.50,'NET30'),
('Acer India','sales@acer.com','9876543214','active',4.40,'NET30'),
('Samsung Electronics','sales@samsung.com','9876543215','active',4.90,'NET30'),
('LG Electronics','sales@lg.com','9876543216','active',4.60,'NET30');

-- Users
INSERT INTO users (email,password_hash,full_name,role,vendor_id) VALUES
('admin@vendorbridge.com','$2b$12$adminhash','System Admin','admin',NULL),
('buyer1@gmail.com','$2b$12$buyerhash1','Urvesh Prajapati','buyer',NULL),
('buyer2@gmail.com','$2b$12$buyerhash2','Rahul Sharma','buyer',NULL),
('dellmanager@dell.com','$2b$12$vendorhash1','Dell Manager','vendor',1),
('hpmanager@hp.com','$2b$12$vendorhash2','HP Manager','vendor',2),
('lenovomanager@lenovo.com','$2b$12$vendorhash3','Lenovo Manager','vendor',3),
('asusmanager@asus.com','$2b$12$vendorhash4','Asus Manager','vendor',4);

-- Categories
INSERT INTO categories (name,description,parent_id) VALUES
('Electronics','Electronic Products',NULL),
('Laptop','All Laptop Products',1),
('Mobile','All Smartphones',1),
('Monitor','Display Devices',1),
('Printer','Printers and Scanners',1),
('Keyboard','Input Devices',1),
('Mouse','Pointing Devices',1);

-- Products
INSERT INTO products (category_id,name,description,brand,image_url,gtin) VALUES
(2,'Dell Inspiron 15','15.6 inch Intel i7 Laptop','Dell','https://dellstatic.luroconnect.com/media/catalog/product/cache/74ae05ef3745aec30d7f5a287debd7f5/c/d/cda16250cto04rino-1.jpg','11111111111111'),
(2,'HP Pavilion 14','14 inch Ryzen 7 Laptop','HP','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ96L3zuBY-GtDs8i74-UBw4A2qfY91KI5pY2DZy_QxbRKjEUzpHKwZcpo&s','22222222222222'),
(2,'Lenovo ThinkPad E14','Business Laptop','Lenovo','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS7FoW9eNKRAwHuqrOi1QZYwu5ndF-oAIv6qw&s','33333333333333'),
(3,'Samsung Galaxy S25','Flagship Smartphone','Samsung','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_ta_HrcDbsHpVuNWHlE6llGX2vMpgAdRv9Q&s','44444444444444'),
(4,'LG UltraWide Monitor','34 inch Monitor','LG','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS5AhPFN3x2Gnm3-5Iq_TmJPYKMp0vYPlSL5Q&s','55555555555555'),
(5,'HP LaserJet Pro','Wireless Printer','HP','https://images.unsplash.com/photo-1612815154858-60aa4c59eaa6','66666666666666'),
(7,'Logitech Wireless Mouse','Bluetooth Mouse','Logitech','https://banner2.cleanpng.com/20180627/ut/kisspng-computer-mouse-logitech-g403-prodigy-gaming-logite-prodigy-5b33801d781101.9307911315301017894918.jpg','77777777777777');

-- Vendor Products
INSERT INTO vendor_products (vendor_id,product_id,vendor_sku,price,compare_at_price,inventory_qty,lead_time_days,attributes) VALUES
(1,1,'DELL-LAP-001',65000,70000,50,2,JSON_OBJECT('ram','16GB')),
(2,2,'HP-LAP-001',62000,68000,40,3,JSON_OBJECT('ram','16GB')),
(3,3,'LEN-LAP-001',59000,64000,35,2,JSON_OBJECT('ram','16GB')),
(6,4,'SAM-MOB-001',85000,90000,70,1,JSON_OBJECT('storage','256GB')),
(7,5,'LG-MON-001',25000,28000,25,2,JSON_OBJECT('size','34 Inch')),
(2,6,'HP-PRN-001',18000,22000,30,2,JSON_OBJECT('type','Laser')),
(4,7,'ASUS-MSE-001',1500,1800,100,1,JSON_OBJECT('connectivity','Bluetooth'));

-- Orders
INSERT INTO orders (buyer_id,total_amount,status,shipping_address,billing_address) VALUES
(2,65000,'processing','Ahmedabad','Ahmedabad'),
(2,62000,'completed','Ahmedabad','Ahmedabad'),
(3,59000,'processing','Surat','Surat'),
(2,85000,'pending','Vadodara','Vadodara'),
(3,25000,'completed','Rajkot','Rajkot'),
(2,18000,'processing','Gandhinagar','Gandhinagar'),
(3,1500,'pending','Bhavnagar','Bhavnagar');

-- Order Items
INSERT INTO order_items (order_id,product_id,vendor_id,vendor_sku,quantity,unit_price,total_price,status) VALUES
(1,1,1,'DELL-LAP-001',1,65000,65000,'processing'),
(2,2,2,'HP-LAP-001',1,62000,62000,'delivered'),
(3,3,3,'LEN-LAP-001',1,59000,59000,'processing'),
(4,4,6,'SAM-MOB-001',1,85000,85000,'pending'),
(5,5,7,'LG-MON-001',1,25000,25000,'delivered'),
(6,6,2,'HP-PRN-001',1,18000,18000,'processing'),
(7,7,4,'ASUS-MSE-001',1,1500,1500,'pending');

-- Requirements
INSERT INTO requirements (buyer_id,title,description,quantity,budget,status) VALUES
(2,'50 Laptops','Need laptops for office',50,3000000,'open'),
(3,'20 Printers','Need printers',20,400000,'quoted'),
(2,'100 Keyboards','Mechanical keyboards',100,500000,'open'),
(3,'80 Mice','Wireless mice',80,200000,'closed'),
(2,'30 Monitors','24 inch monitors',30,600000,'open'),
(3,'25 Mobiles','Android phones',25,750000,'quoted'),
(2,'10 Workstations','High-end PCs',10,1200000,'open');

-- Quotations
INSERT INTO quotations (requirement_id,vendor_id,quoted_amount,delivery_days,message,status) VALUES
(1,1,2800000,7,'Dell quotation','pending'),
(2,2,380000,5,'HP quotation','accepted'),
(3,4,450000,4,'Asus quotation','pending'),
(4,7,180000,3,'LG quotation','rejected'),
(5,1,550000,6,'Dell monitors','pending'),
(6,6,700000,5,'Samsung phones','accepted'),
(7,3,1150000,10,'Lenovo workstations','pending');

-- Reviews
INSERT INTO reviews (buyer_id,product_id,vendor_id,rating,comment) VALUES
(2,1,1,5,'Excellent laptop'),
(3,2,2,4,'Good performance'),
(2,3,3,5,'Great business laptop'),
(3,4,6,4,'Nice phone'),
(2,5,7,5,'Excellent monitor'),
(3,6,2,4,'Good printer'),
(2,7,4,5,'Very smooth mouse');

-- Notifications
INSERT INTO notifications (user_id,title,message,is_read) VALUES
(2,'Order Update','Your order is processing',0),
(3,'Quote Received','Vendor submitted quotation',0),
(4,'New Requirement','Buyer posted requirement',1),
(5,'Order Delivered','Order delivered successfully',1),
(6,'Quote Accepted','Your quotation accepted',0),
(7,'Inventory Alert','Low stock warning',0),
(1,'System Notice','Daily report generated',1);

-- Recommendations
INSERT INTO recommendations (user_id,product_id,recommendation_score) VALUES
(2,1,95.5),(2,4,92.0),(3,2,90.0),(3,5,88.5),(2,7,85.0),(3,6,87.0),(2,3,91.0);


