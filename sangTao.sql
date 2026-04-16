create database sangTao;
use sangTao;
-- Khách hàng nhập quantity là số âm => dùng check(quantity > 0) ở quantity
create table PRODUCTS (
	ProductID int primary key,
    ProductName varchar(100) unique not null
);
insert into PRODUCTS
values (101, 'Loc sua');
CREATE TABLE CART_ITEMS (
	CartItemID INT PRIMARY KEY auto_increment,
	UserID INT not null,
	ProductID INT not null,
	Quantity INT check(Quantity > 0),
	AddedDate DATETIME DEFAULT (current_timestamp()),
    unique (UserID, ProductID),
    foreign key (ProductID) references PRODUCTS(ProductID)
);
-- Add to cart
-- Khách hàng bấm add to cart đúng mặt hàng đã có sẵn trong giỏ => thay đổi số lượng của Quantity đầu ra = Quantity cũ + Quantity mới
INSERT INTO CART_ITEMS (UserID, ProductID, Quantity)
VALUES (1, 101, 1) as new
ON DUPLICATE KEY UPDATE Quantity = CART_ITEMS.Quantity + new.Quantity; -- Chạy khi unique (UserID, ProductID) phát hiện sai ràng buộc
-- View cart
select CART_ITEMS.CartItemID, CART_ITEMS.UserID, PRODUCTS.ProductName, Quantity, AddedDate
from CART_ITEMS -- Bảng chính
join PRODUCTS -- Bảng phụ
on CART_ITEMS.ProductID = PRODUCTS.ProductID; -- Điều kiện để xác định đúng giá trị cần hiển thị
-- Update quantity
update CART_ITEMS
set quantity = 5
where UserID = 1;
-- Remove item
delete from CART_ITEMS
where UserID = 1;