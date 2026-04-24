create database hackathon;
use hackathon;
create table Customer (
	customer_id varchar(5) primary key not null,
    customer_name varchar(100) not null,
    customer_email varchar(100) not null unique,
    customer_phone varchar(15) not null unique,
    customer_address varchar(255) not null
);
create table Product (
	product_id varchar(5) primary key not null, 
	product_name varchar(50) not null,
	product_price decimal(10,2) not null,
	category varchar(20) not null,
	stock_quantity int not null
);
create table Orders (
	order_id int primary key not null auto_increment,
	order_date date not null,
	order_quantity int not null,
	total_amount decimal(10,2) not null,
    customer_id varchar(5) not null,
    foreign key (customer_id) references Customer(customer_id),
	product_id  varchar(5) not null,
    foreign key (product_id) references Product(product_id)
);
create table Payment (
	payment_id int primary key not null auto_increment,
	payment_method varchar(50) not null,
	payment_date date not null,
	payment_status varchar(50) not null,
    order_id int not null,
    foreign key (order_id) references Orders(order_id)
);
insert into Customer(customer_id,customer_name,customer_email,customer_phone,customer_address) value 
('C001','Nguyen Anh Tu','tu.nguyen@example.com','0987654321','Hanoi'),
('C002','Tran Thi Mai','mai.tran@example.com','0987654322','Ho Chi Minh'),
('C003','Le Minh Hoang','hoang.le@example.com','0987654323','Danang'),
('C004','Pham Hoang Nam','nam.pham@example.com','0987654324','Hue'),
('C005','Vu Minh Thu','thu.vu@example.com','0987654325','Hai Phong');
insert into Product(product_id,product_name,category,product_price,stock_quantity) value 
('P001','Laptop Dell','Electronics',15000,10),
('P002','iPhone 15','Electronics',20000,5),
('P003','T-Shirt','Clothing',200,50),
('P004','Running Shoes','Footwear',1500,20),
('P005','Table Lamp','Furniture',500,15);
insert into Orders(customer_id,product_id,order_date,order_quantity,total_amount) value 
('C001','P001','2025-06-01',1,15000),
('C002','P003','2025-06-02',2,400),
('C003','P002','2025-06-03',1,20000),
('C001','P004','2025-06-04',1,1500),
('C005','P001','2025-06-05',2,30000);
insert into Payment(payment_id,payment_date,payment_method,payment_status,order_id) value 
(1,'2025-06-01','Banking','Paid',1),
(2,'2025-06-02','Cash','Paid',2),
(3,'2025-06-03','Credit Card','Paid',3),
(4,'2025-06-04','Banking','Pending',4),
(5,'2025-06-05','Credit Card','Paid',5);

update Customer
set customer_phone = '0999888777'
where customer_id = 'C001';

update Product
set stock_quantity = stock_quantity + 50
where product_id = 'P003';

update Product
set product_price = product_price * (1+0.1)
where product_id = 'P003';


set sql_safe_updates = 0;
delete from Payment 
where payment_status in ('Pending','Banking');
select product_id,product_name,product_price 
from Product
where category = 'Electronics' and product_price > 10000;

select customer_name,customer_email,customer_address 
from Customer
where customer_name like 'Nguyen%';

select order_id,order_date,total_amount
from Orders
order by total_amount desc;

select payment_date
from Payment
order by payment_date desc
limit 3;

select product_id,product_name
from Product
limit 3 offset 2;

select od.order_id,c.customer_name,p.product_name,od.total_amount
from Orders od
inner join Product p on p.product_id = od.product_id
inner join Customer c on c.customer_id = od.customer_id
where od.total_amount > 1000;

select p.product_id, p.product_name , od.order_id 
from Product p
left join Orders od on p.product_id = od.customer_id;

select c.customer_name , count(od.order_quantity) as Total_Revenue
from Orders od
inner join Customer c on c.customer_id = od.customer_id
group by c.customer_name,od.order_quantity
having count(od.order_quantity) >= 2;

select od.order_id,customer_name,product_name,payment_method,payment_status
from Orders od
inner join Customer c on od.customer_id = c.customer_id
inner join Payment p on od.order_id = p.order_id
inner join Product pd on od.product_id = pd.product_id
;
select c.customer_name,c.customer_phone
from Orders od
inner join Customer c on c.customer_id = od.customer_id
inner join Product p on p.product_id = od.product_id
where p.category = 'Electronics';

