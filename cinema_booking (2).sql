
drop database if exists cinema_db;
create database cinema_db;
use cinema_db;

create table genres (
    genre_id int auto_increment primary key,
    genre_name varchar(30) not null unique
);

create table languages (
    language_id int auto_increment primary key,
    language_name varchar(30) not null unique
);

create table movies (
    movie_id int auto_increment primary key,
    title varchar(100) not null,
    genre_id int not null,
    language_id int not null,
    duration_min smallint not null check (duration_min > 0),
    certificate enum('U','UA','A') not null,
    release_date date not null,
    foreign key (genre_id) references genres(genre_id),
    foreign key (language_id) references languages(language_id)
);

create table screens (
    screen_id int auto_increment primary key,
    screen_name varchar(20) not null unique,
    total_seats smallint not null check (total_seats > 0),
    screen_type enum('Normal','3D','IMAX') not null default 'Normal'
);

create table shows (
    show_id int auto_increment primary key,
    movie_id int not null,
    screen_id int not null,
    show_date date not null,
    show_time time not null,
    ticket_price decimal(6,2) not null check (ticket_price > 0),
    foreign key (movie_id) references movies(movie_id),
    foreign key (screen_id) references screens(screen_id),
    unique (screen_id, show_date, show_time)
);

create table customers (
    customer_id int auto_increment primary key,
    full_name varchar(80) not null,
    phone char(10) not null unique,
    email varchar(100) unique
);

create table bookings (
    booking_id int auto_increment primary key,
    customer_id int not null,
    show_id int not null,
    seats_booked tinyint not null check (seats_booked between 1 and 10),
    total_amount decimal(8,2) not null check (total_amount > 0),
    booking_time datetime not null default current_timestamp,
    status enum('Confirmed','Cancelled') not null default 'Confirmed',
    foreign key (customer_id) references customers(customer_id),
    foreign key (show_id) references shows(show_id)
);

create table payments (
    payment_id int auto_increment primary key,
    booking_id int not null unique,
    payment_method enum('UPI','Card','Cash') not null,
    amount decimal(8,2) not null check (amount > 0),
    payment_date datetime not null default current_timestamp,
    payment_status enum('Paid','Refunded') not null default 'Paid',
    foreign key (booking_id) references bookings(booking_id)
);

insert into genres (genre_name) values
('Action'), ('Comedy'), ('Drama'), ('Thriller'), ('Romance');

insert into languages (language_name) values
('Malayalam'), ('Hindi'), ('Tamil'), ('English'), ('Telugu');

insert into movies (title, genre_id, language_id, duration_min, certificate, release_date) values
('Kerala Chase', 1, 1, 145, 'UA', '2026-10-15'),
('Chirichu Chirichu', 2, 1, 130, 'U', '2026-10-22'),
('Monsoon Letters', 3, 2, 150, 'U', '2026-10-01'),
('Dark Alley', 4, 4, 125, 'A', '2026-11-01'),
('Premam Again', 5, 3, 140, 'UA', '2026-10-29');

insert into screens (screen_name, total_seats, screen_type) values
('Screen 1', 120, 'Normal'),
('Screen 2', 100, 'Normal'),
('Screen 3', 80, '3D'),
('Screen 4', 150, 'IMAX'),
('Screen 5', 60, 'Normal');

insert into shows (movie_id, screen_id, show_date, show_time, ticket_price) values
(1, 1, '2026-11-10', '18:30:00', 150.00),
(2, 2, '2026-11-10', '21:00:00', 200.00),
(3, 4, '2026-11-11', '15:00:00', 250.00),
(4, 3, '2026-11-11', '21:30:00', 180.00),
(5, 5, '2026-11-12', '10:30:00', 150.00),
(1, 4, '2026-11-12', '19:00:00', 220.00);

insert into customers (full_name, phone, email) values
('Arun Kumar', '9876543210', 'arun@example.com'),
('Fathima Rinsha', '9847012345', 'fathima@example.com'),
('Rahul Menon', '9946098765', 'rahul@example.com'),
('Sneha Nair', '9495011223', 'sneha@example.com'),
('Anas Mohammed', '9633044556', 'anas@example.com');

insert into bookings (customer_id, show_id, seats_booked, total_amount, booking_time, status) values
(1, 1, 2, 300.00, '2026-11-08 10:15:00', 'Confirmed'),
(2, 2, 3, 600.00, '2026-11-08 12:40:00', 'Confirmed'),
(3, 3, 1, 250.00, '2026-11-09 09:05:00', 'Confirmed'),
(4, 4, 4, 720.00, '2026-11-09 11:30:00', 'Confirmed'),
(5, 5, 2, 300.00, '2026-11-09 14:20:00', 'Confirmed'),
(1, 6, 2, 440.00, '2026-11-09 16:00:00', 'Cancelled');

insert into payments (booking_id, payment_method, amount, payment_date, payment_status) values
(1, 'UPI', 300.00, '2026-11-08 10:16:00', 'Paid'),
(2, 'Card', 600.00, '2026-11-08 12:41:00', 'Paid'),
(3, 'UPI', 250.00, '2026-11-09 09:06:00', 'Paid'),
(4, 'Cash', 720.00, '2026-11-09 11:35:00', 'Paid'),
(5, 'UPI', 300.00, '2026-11-09 14:21:00', 'Paid'),
(6, 'Card', 440.00, '2026-11-09 16:01:00', 'Refunded');

show databases like 'cinema_db';
show tables;

select * from genres;
select * from languages;
select * from movies;
select * from screens;
select * from shows;
select * from customers;
select * from bookings;
select * from payments;

select b.booking_id, c.full_name, m.title, s.screen_name,
       sh.show_date, sh.show_time, b.seats_booked, b.total_amount,
       p.payment_method, p.payment_status
from bookings b
join customers c on b.customer_id = c.customer_id
join shows sh on b.show_id = sh.show_id
join movies m on sh.movie_id = m.movie_id
join screens s on sh.screen_id = s.screen_id
join payments p on b.booking_id = p.booking_id;
