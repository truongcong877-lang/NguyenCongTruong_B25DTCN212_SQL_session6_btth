create database btth;
use btth;

create table users(
   user_id int primary key auto_increment,
   user_name varchar(50)
);

create table hotels(
   hotel_id int primary key auto_increment,
   hotel_name varchar(100),
   star_rating int
);

create table bookings(
   booking_id int primary key auto_increment,
   user_id int,
   hotel_id int,
   total_price decimal(15, 2),
   `status` varchar(50)
);

insert into users (user_name)
values
('Nguyen Van A'), 
('Tran Thi B'), 
('Le Van C');

insert into hotels (hotel_name, star_rating)
values
('Vinpearl Resort', 5), 
('Muong Thanh', 4), 
('Boutique Hotel', 3);

insert into bookings (user_id, hotel_id, total_price, `status`)
values
(1, 1, 30000000, 'COMPLETED'),
(1, 1, 25000000, 'COMPLETED'),
(1, 2, 10000000, 'COMPLETED'),
(2, 1, 60000000, 'COMPLETED'),
(2, 1, -2000000, 'COMPLETED'), 
(3, 2, 55000000, 'COMPLETED'),
(3, 1, 15000000, 'PENDING');

select 
   u.user_name Ten_khach_hang,
   h.star_rating Xep_hang,
   sum(b.total_price) Tong_chi_tieu
from bookings b
join users u on u.user_id = b.user_id
join hotels h on h.hotel_id = b.hotel_id
where 
   b.`status` = 'COMPLETED'
and b.total_price > 0
group by 
   u.user_name,
   h.star_rating
having sum(b.total_price) > 50000000
order by
   h.star_rating desc,
   Tong_chi_tieu desc;

