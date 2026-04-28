create database SalesManagement;
use SalesManagement;

create table Product (
	product_id int auto_increment primary key,
    product_name varchar(100),
    product_manufacturer varchar(100),
    product_price decimal(10,2),
    product_quantity int
);

create table Customer (
	customer_id int auto_increment primary key,
    customer_name varchar(50),
    customer_email varchar(50),
    customer_phone varchar(10),
    customer_address varchar(100)
);

create table Orders (
	order_id varchar(10) primary key,
    order_date date,
    customer_id int,
    order_price decimal(10,2),
    foreign key (customer_id) references Customer(customer_id)
);

create table orderDetail (
	order_id int,
    product_id int,
    product_quantity int,
    product_price decimal(10,2),
    primary key (order_id, product_id),
	foreign key (order_id) references Orders(order_id),
    foreign key (product_id) references Product(product_id)
);

alter table Orders 
add note text;

alter table Product
change product_manufacturer NhaSanXuat varchar(100);

drop table orderDetail;
drop table Orders;

insert into Product ( product_name, NhaSanXuat, product_price, product_quantity)
values 
('MacBook Air M2','Apple', 20000000,10),
('iPhone 13', 'Apple',15000000, 15 ),
('Dell XPS 13', 'Dell', 18000000, 8),
('HP Pavilion', 'HP', 12000000, 12),
('Asus TUF','Asus', 14000000, 7);

insert into Customer (customer_name, customer_email, customer_phone, customer_address)
values
('Nguyen Van A', 'nguyenvana@gmail.com','0123456789','HCM'),
('Tran Thi B', 'tranthib@gmail.com' ,null,'HN' ),
('Le Van C', 'levanc@gmail.com', '0987654321', 'DN'),
('Pham Thi D', 'phamthid@gmail.com', null, 'CT'),
('Hoang Van E', 'hoangvane@gmail.com', '0147852698', 'HP');

insert into Orders (order_id,customer_id, order_date, order_price)
values 
('DH001',1, '2025-01-01', 20000000),
('DH002',2, '2025-01-02', 15000000),
('DH003',3, '2025-01-03', 18000000),
('DH004',4, '2025-01-04', 12000000),
('DH005',5, '2025-01-05', 14000000);

insert into orderDetail (order_id, product_id, product_quantity, product_price)
values 
('DH001',1,1,20000000),
('DH002',2,1,15000000),
('DH003',3,1,18000000),
('DH004',4,1,12000000),
('DH005',5,1,14000000);

update Product
set product_price = product_price * 1.1
where NhaSanXuat = 'Apple';

delete from Customer 
where customer_phone is null;

select * from Product
where product_price between 10000000 and 20000000;

select product_name from Product
where product_id in (
	select product_id from orderDetail 
    where order_id = 'DH001'
);

select * from Customer
where customer_id in (
    select customer_id from Orders
    where order_id in (
        select order_id from orderDetail
        where product_id = (
            select product_id from Product
            where product_name = 'MacBook Air M2'
        )
    )
);