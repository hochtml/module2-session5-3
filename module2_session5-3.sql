CREATE TABLE products (
product_id INT AUTO_INCREMENT PRIMARY KEY,
product_name VARCHAR (100) NOT NULL,
category VARCHAR (100) NOT NULL,
price DECIMAL (10,2) NOT NULL
);
-- Viết câu lệnh SQL để:
-- Hiển thị các sản phẩm có:
-- giá cao hơn giá trung bình của tất cả sản phẩm
SELECT * FROM products
WHERE price > (
SELECT AVG (price) FROM products
);
-- Hiển thị sản phẩm có:
-- giá cao nhất trong từng loại sản phẩm
SELECT * FROM products AS p
WHERE price = (
SELECT MAX(price) FROM products
WHERE category = p.category
);
-- Hiển thị các sản phẩm thuộc loại:
-- có ít nhất một sản phẩm giá trên 20.000.000
SELECT * FROM products AS p
WHERE category IN (
SELECT category FROM products
WHERE price > 20000000 
);
