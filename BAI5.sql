CREATE TABLE CART_ITEM (
	cardItem_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL CHECK(user_id >=0) UNIQUE,
    product_id INT NOT NULL CHECK(product_id >=0) UNIQUE,
    Quantity INT NOT NULL CHECK(Quantity >=0),
    Added_date DATETIME DEFAULT current_timestamp
);



-- CÓ NG DÙNG ID 123 VÀ SẢN PHẨN LÀ SỮA ID 43
-- 1 thêm vào dữ liệu
INSERT INTO CART_ITEM(user_id, product_id, Quantity)
VALUES(123,43,1)
ON DUPLICATE KEY UPDATE Quantity = Quantity + 1;

-- 2 View Carts
SELECT cardItem_id, user_id, product_id, Quantity FROM CART_ITEM WHERE user_id = 123;

-- 3 update quantity
SET SQL_SAFE_UPDATES = 0;
UPDATE CART_ITEM
SET Quantity = 5 WHERE user_id = 123  AND product_id = 43 AND 5 > 0;

-- 4 remove item
DELETE FROM CART_ITEM 
WHERE user_id = 123 
  AND product_id = 43;