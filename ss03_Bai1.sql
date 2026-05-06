create database cntt8_ss03;
use cntt8_ss03;
-- Phần Phân tích:
/*
	Nguyên nhân gây ra việc toàn bộ giá của sản phẩm bị giảm 10% là bởi vì nhân viên thực tập đã không dùng mệnh đề WHERE.
    Do thiếu đi mệnh đề WHERE để kiểm soát ngành hàng cần cập nhật nên lệnh update đã áp dụng thay đổi lên toàn bộ các mặt hàng 
*/
create table products(
	ProductID int primary key,
    ProductName varchar(100),
    Category varchar(50),
    OriginalPrice decimal(18,2)
);
insert into products (ProductID, ProductName, Category, OriginalPrice) values
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filterer Fresh Milk 3', 'Food', 28000);
update products set OriginalPrice = OriginalPrice * 0.9 where Category = 'Electronics'