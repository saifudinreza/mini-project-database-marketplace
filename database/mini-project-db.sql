create database marketplace_digital;

use  marketplace_digital;

-- TABEL USER
create table Users (
	user_id int auto_increment primary key,
    username varchar(100) not null,
    email varchar(150) not null unique,
    password varchar(255) not null,
    role enum('buyer', 'seller') not null default 'buyer',
    created_at datetime default current_timestamp
);

-- TABEL PRODUK KATEGORI
create table Product_category (
	category_id int auto_increment primary key,
    category_name varchar(100) not null,
    description text
);


-- TABLE PRODUK-- 
create table Product (
product_id int auto_increment primary key,
category_id int not null,
user_id int not null,
product_name varchar(200) not null,
description text,
price decimal(15, 2) not null,
stock int not null default 0,
file_url varchar(500),
created_at datetime default current_timestamp,

constraint fk_product_category
	foreign key (category_id) references Product_category(category_id),
constraint fk_product_user
	foreign key (user_id) references Users(user_id)
);


-- TABLE TRANSAKSI
create table Transactions (
	transaction_id int auto_increment primary key,
    user_id int not null,
    product_id int not null,
    quantity int not null default 1,
    total_price decimal(15, 2) not null,
    status enum('pending', 'success', 'failed') not null default 'pending',
    transaction_date datetime default current_timestamp,
    
    constraint fk_transaction_user
		foreign key (user_id) references Users(user_id),
        
	constraint fk_transaction_product
		foreign key (product_id) references Product(product_id)
);


-- INSERT DATA KE TABLE USERS
INSERT INTO Users (username, email, password, role) VALUES
('Budi Santoso',     'budi@email.com',     'hash_pass1',  'seller'),
('Siti Rahayu',      'siti@email.com',     'hash_pass2',  'seller'),
('Ahmad Fauzi',      'ahmad@email.com',    'hash_pass3',  'seller'),
('Dewi Lestari',     'dewi@email.com',     'hash_pass4',  'buyer'),
('Eko Prasetyo',     'eko@email.com',      'hash_pass5',  'buyer'),
('Fitri Handayani',  'fitri@email.com',    'hash_pass6',  'buyer'),
('Galih Wicaksono',  'galih@email.com',    'hash_pass7',  'seller'),
('Hana Pertiwi',     'hana@email.com',     'hash_pass8',  'buyer'),
('Irfan Maulana',    'irfan@email.com',    'hash_pass9',  'buyer'),
('Saifudin Reza',     'reza@email.com',     'hash_pass10', 'seller'),
('Kartika Sari',     'kartika@email.com',  'hash_pass11', 'buyer'),
('Luthfi Hakim',     'luthfi@email.com',   'hash_pass12', 'seller');



-- INSERT KE TABLE PRODUCT_CATEGORY
INSERT INTO Product_Category (category_name, description) VALUES
('E-Book', 'Buku digital dalam format PDF, EPUB, atau MOBI'),
('Online Course', 'Kursus digital berbentuk video atau modul pembelajaran'),
('Software & Tools', 'Aplikasi desktop, mobile, atau tools produktivitas'),
('Template & UI Kit', 'Template website, mobile app, Figma, atau design kit'),
('Website Theme', 'Theme WordPress, Shopify, atau CMS lainnya'),
('Stock Asset', 'Foto, video, audio, atau asset digital lainnya'),
('Plugin & Extension', 'Plugin WordPress, browser extension, atau addon sistem'),
('Game Digital', 'Game PC, mobile, atau asset game digital'),
('Membership & Subscription', 'Produk berbasis langganan atau akses premium'),
('Source Code', 'Source code aplikasi web, mobile, atau backend system');



INSERT INTO Product (category_id, user_id, product_name, description, price, stock, file_url) VALUES
(1,  1,  'Belajar JavaScript Dasar PDF',      'E-book lengkap 200 halaman membahas fundamental JavaScript dari dasar hingga OOP.',         75000,  999,  'https://yourdomain.com/files/ebook-javascript-dasar.pdf'),
(1,  1,  'E-Book Panduan Digital Marketing',    'Strategi marketing digital yang efektif',     125000, 30,  'storage/ebooks/digmark.pdf'),
(2,  2,  'React Admin Dashboard Template',         'Template dashboard React siap pakai dengan autentikasi dan REST API integration.',   150000,  300, 'https://yourdomain.com/files/react-admin-dashboard.zip'),
(2,  2,  'Template Presentasi Bisnis Premium',   '50 slide presentasi bisnis yang elegan',     95000,  999, 'storage/template/ppt.zip'),
(3,  3,  'Source Code Toko Online Laravel',      'Full source code e-commerce dengan Laravel', 450000, 20,  'storage/code/laravel.zip'),
(3,  7,  'Script Login System PHP Native',       'Sistem autentikasi lengkap dengan PHP',      99000,  80,  'storage/code/login.zip'),
(4,  7,  'UI Kit Dashboard Admin',               '200+ komponen dashboard siap pakai',         185000, 999, 'storage/uikit/dashboard.fig'),
(4,  10, 'Mobile UI Kit E-Commerce',             'Desain UI aplikasi belanja mobile lengkap',  220000, 999, 'storage/uikit/mobile.fig'),
(5,  3,  'Preset Lightroom Foto Produk',         '30 preset profesional untuk foto produk',    65000,  999, 'storage/preset/lr.zip'),
(6,  10, 'Paket Sound Effect Cinematic',         '500+ sound effect untuk video cinematic',    145000, 999, 'storage/audio/sfx.zip'),
(7,  12, 'Footage Alam Indonesia 4K',            '50 klip video alam Indonesia resolusi 4K',   350000, 0,   'storage/video/alam.zip'),
(8,  1,  'Kursus UI UX Design Lengkap',          'Belajar UI/UX dari nol hingga portfolio',    525000, 40,  'storage/course/uiux'),
(8,  12, 'Kursus Full Stack Web Development',    'React + Laravel + MySQL dari dasar',         650000, 0,   'storage/course/fullstack'),
(9,  2,  'Font Collection Indonesian Vibe',      '15 font unik bertema Indonesia',             45000,  999, 'storage/font/indo.zip'),
(10, 3,  'Plugin SEO Optimizer WordPress',       'Optimalkan SEO website WordPress kamu',      175000, 60,  'storage/plugin/seo.zip');



-- user_id buyer yang valid: 4(Dewi), 5(Eko), 6(Fitri), 8(Hana), 9(Irfan), 11(Kartika)
INSERT INTO Transactions (user_id, product_id, quantity, total_price, status) VALUES
(4,  1,  1, 79000,  'success'),
(4,  3,  1, 55000,  'success'),
(5,  5,  1, 450000, 'success'),
(5,  7,  1, 185000, 'success'),
(6,  2,  1, 125000, 'success'),
(6,  9,  1, 65000,  'success'),
(8,  14, 1, 45000,  'success'),
(8,  12, 1, 525000, 'pending'),
(9,  6,  1, 99000,  'success'),
(9,  8,  1, 220000, 'success'),
(11, 10, 1, 145000, 'success'),
(11, 4,  1, 95000,  'failed');



-- Menampilkan SELURUH produk dari tabel
select * from product;


--  Menampilkan NAMA dan HARGA produk saja
select product_name, price from product;


-- Menampilkan produk dengan harga antara 50.000 - 200.000
select product_name, price from product 
where price between 50000 and 200000;


-- Menampilkan produk yg stocknya = 0 atau harga diatas 500000
select product_name, price, stock from product 
where stock = 0 or price > 500000;


-- Menampilkan product dengan harga tertinggi
select product_name, price from product 
order by price desc 
limit 5;


 -- Agregate and conditional logic
 -- Menghitung total user yg terdaftar
 select count(*) as total_user from Users;
 
 
-- Menghitung total produk yg tersedia
select count(*) as total_product from Product;


 -- menghitung jumlah produk perkategori
 select
	pc.category_name as nama_categori,
    count(p.product_id) as jumlah_product
from Product p
join product_category pc on p.category_id = pc.category_id
group by p.category_id, pc.category_name;


-- menghitung rata rata harga produk perkategori
select 
	pc.category_name as nama_category,
    round(avg(p.price), 0) as rata_rata_harga
from Product p
join Product_category pc on p.category_id = pc.category_id
group by p.category_id, pc.category_name;


-- Menampilkan kategori yg punya lebih dari 3 product
SELECT 
    pc.category_name        AS nama_kategori,
    COUNT(p.product_id)     AS jumlah_produk
FROM Product p
JOIN Product_Category pc ON p.category_id = pc.category_id
GROUP BY p.category_id, pc.category_name
HAVING COUNT(p.product_id) > 3;


 -- JOIN STATEMENTS
 -- Menampilkan daftar produk beserta Nama kategorynya ( inner join)
 select
	p.product_name as nama_produk,
    pc.category_name as kategori,
    p.price as harga
from Product p
inner join product_category pc on p.category_id = pc.category_id;


-- Menampilkan semua produk meskipun belum punya produk (LEFT JOIN)
select
	pc.category_name as category,
    p.product_name as nama_produk
from product_category pc
left join product p on pc.category_id  = p.category_id;



-- menampilkan semua user meskipun belum pernah beli (left join)
select
	u.username as name_user,
    u.role,
    t.transaction_id,
    t.total_price
from Users u
left join Transactions t on u.user_id = t.user_id;


-- menampilkan daftar transaksi beserta nama buyer (INNER JOIN)
SELECT 
    t.transaction_id,
    u.username          AS nama_buyer,
    t.total_price,
    t.status,
    t.transaction_date
FROM Transactions t
INNER JOIN Users u ON t.user_id = u.user_id;


-- Menampilkan daftar produk beserta nama seller yg upload (INNER JON)
select
	p.product_name as nama_produk,
    u.username as nama_seller,
    p.price as harga,
    p.stock
from Product p
inner join Users u on p.user_id = u.user_id;


