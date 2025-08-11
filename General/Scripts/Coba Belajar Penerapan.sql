CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE produk (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10, 2)
);

CREATE TABLE pesan (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE barang (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES pesan(order_id),
    FOREIGN KEY (product_id) REFERENCES produk(product_id)
);

INSERT INTO customers (customer_id, name, email, city) VALUES
(1, 'Customer 1', 'customer1@email.com', 'Semarang'),
(2, 'Customer 2', 'customer2@email.com', 'Jakarta'),
(3, 'Customer 3', 'customer3@email.com', 'Jakarta'),
(4, 'Customer 4', 'customer4@email.com', 'Semarang'),
(5, 'Customer 5', 'customer5@email.com', 'Surabaya'),
(6, 'Customer 6', 'customer6@email.com', 'Bandung'),
(7, 'Customer 7', 'customer7@email.com', 'Bandung'),
(8, 'Customer 8', 'customer8@email.com', 'Bandung'),
(9, 'Customer 9', 'customer9@email.com', 'Semarang'),
(10, 'Customer 10', 'customer10@email.com', 'Jakarta'),
(11, 'Customer 11', 'customer11@email.com', 'Semarang'),
(12, 'Customer 12', 'customer12@email.com', 'Semarang'),
(13, 'Customer 13', 'customer13@email.com', 'Medan'),
(14, 'Customer 14', 'customer14@email.com', 'Jakarta'),
(15, 'Customer 15', 'customer15@email.com', 'Medan'),
(16, 'Customer 16', 'customer16@email.com', 'Yogyakarta'),
(17, 'Customer 17', 'customer17@email.com', 'Jakarta'),
(18, 'Customer 18', 'customer18@email.com', 'Jakarta'),
(19, 'Customer 19', 'customer19@email.com', 'Jakarta'),
(20, 'Customer 20', 'customer20@email.com', 'Bandung'),
(21, 'Customer 21', 'customer21@email.com', 'Bandung'),
(22, 'Customer 22', 'customer22@email.com', 'Medan'),
(23, 'Customer 23', 'customer23@email.com', 'Medan'),
(24, 'Customer 24', 'customer24@email.com', 'Jakarta'),
(25, 'Customer 25', 'customer25@email.com', 'Medan'),
(26, 'Customer 26', 'customer26@email.com', 'Bandung'),
(27, 'Customer 27', 'customer27@email.com', 'Semarang'),
(28, 'Customer 28', 'customer28@email.com', 'Semarang'),
(29, 'Customer 29', 'customer29@email.com', 'Semarang'),
(30, 'Customer 30', 'customer30@email.com', 'Medan'),
(31, 'Customer 31', 'customer31@email.com', 'Yogyakarta'),
(32, 'Customer 32', 'customer32@email.com', 'Bandung'),
(33, 'Customer 33', 'customer33@email.com', 'Yogyakarta'),
(34, 'Customer 34', 'customer34@email.com', 'Medan'),
(35, 'Customer 35', 'customer35@email.com', 'Surabaya'),
(36, 'Customer 36', 'customer36@email.com', 'Jakarta'),
(37, 'Customer 37', 'customer37@email.com', 'Bandung'),
(38, 'Customer 38', 'customer38@email.com', 'Semarang'),
(39, 'Customer 39', 'customer39@email.com', 'Yogyakarta'),
(40, 'Customer 40', 'customer40@email.com', 'Surabaya'),
(41, 'Customer 41', 'customer41@email.com', 'Surabaya'),
(42, 'Customer 42', 'customer42@email.com', 'Bandung'),
(43, 'Customer 43', 'customer43@email.com', 'Bandung'),
(44, 'Customer 44', 'customer44@email.com', 'Surabaya'),
(45, 'Customer 45', 'customer45@email.com', 'Jakarta'),
(46, 'Customer 46', 'customer46@email.com', 'Jakarta'),
(47, 'Customer 47', 'customer47@email.com', 'Yogyakarta'),
(48, 'Customer 48', 'customer48@email.com', 'Jakarta'),
(49, 'Customer 49', 'customer49@email.com', 'Surabaya'),
(50, 'Customer 50', 'customer50@email.com', 'Surabaya');

INSERT INTO produk (product_id, product_name, price) VALUES
(1, 'Router 1', 4151682.79),
(2, 'Laptop 2', 11013543.85),
(3, 'Smartphone 3', 2091185.9),
(4, 'Speaker 4', 1412302.92),
(5, 'Printer 5', 12483718.8),
(6, 'Router 6', 13310413.28),
(7, 'Webcam 7', 8765944.14),
(8, 'Mouse 8', 925909.66),
(9, 'Monitor 9', 11652758.03),
(10, 'Mouse 10', 12865936.38),
(11, 'Mouse 11', 5856861.82),
(12, 'Tablet 12', 9626345.55),
(13, 'Webcam 13', 2649147.93),
(14, 'Webcam 14', 3340228.7),
(15, 'Printer 15', 10601849.62),
(16, 'Mouse 16', 9234682.33),
(17, 'Keyboard 17', 8128563.19),
(18, 'Monitor 18', 2660186.78),
(19, 'Speaker 19', 4231730.45),
(20, 'Smartphone 20', 3489323.82);

INSERT INTO pesan (order_id, customer_id, order_date) VALUES
(1, 21, '2024-07-24'),
(2, 50, '2024-07-20'),
(3, 4, '2024-06-15'),
(4, 3, '2024-07-22'),
(5, 21, '2024-06-26'),
(6, 18, '2024-06-05'),
(7, 14, '2024-07-29'),
(8, 37, '2024-07-27'),
(9, 46, '2024-06-21'),
(10, 14, '2024-07-12'),
(11, 32, '2024-06-26'),
(12, 42, '2024-06-30'),
(13, 10, '2024-06-17'),
(14, 9, '2024-06-16'),
(15, 48, '2024-07-06'),
(16, 35, '2024-06-17'),
(17, 48, '2024-07-08'),
(18, 28, '2024-07-28'),
(19, 38, '2024-06-26'),
(20, 24, '2024-06-15'),
(21, 9, '2024-07-03'),
(22, 32, '2024-06-06'),
(23, 49, '2024-06-04'),
(24, 8, '2024-06-10'),
(25, 41, '2024-06-11'),
(26, 44, '2024-06-28'),
(27, 39, '2024-06-05'),
(28, 25, '2024-06-25'),
(29, 39, '2024-06-30'),
(30, 34, '2024-06-17'),
(31, 36, '2024-07-26'),
(32, 1, '2024-07-14'),
(33, 47, '2024-06-08'),
(34, 44, '2024-07-27'),
(35, 35, '2024-07-19'),
(36, 18, '2024-07-20'),
(37, 42, '2024-06-22'),
(38, 8, '2024-06-19'),
(39, 28, '2024-06-11'),
(40, 30, '2024-06-01'),
(41, 47, '2024-07-27'),
(42, 47, '2024-06-17'),
(43, 33, '2024-07-19'),
(44, 12, '2024-07-03'),
(45, 7, '2024-07-26'),
(46, 41, '2024-06-20'),
(47, 41, '2024-07-03'),
(48, 39, '2024-06-13'),
(49, 10, '2024-06-24'),
(50, 49, '2024-06-11'),
(51, 35, '2024-07-20'),
(52, 34, '2024-07-29'),
(53, 1, '2024-07-09'),
(54, 21, '2024-07-02'),
(55, 2, '2024-06-08'),
(56, 24, '2024-07-27'),
(57, 20, '2024-06-16'),
(58, 4, '2024-06-16'),
(59, 37, '2024-07-31'),
(60, 6, '2024-06-06'),
(61, 47, '2024-07-02'),
(62, 5, '2024-07-19'),
(63, 35, '2024-07-20'),
(64, 9, '2024-06-09'),
(65, 43, '2024-07-01'),
(66, 36, '2024-06-11'),
(67, 17, '2024-07-04'),
(68, 39, '2024-06-28'),
(69, 14, '2024-07-30'),
(70, 35, '2024-07-19'),
(71, 47, '2024-07-15'),
(72, 13, '2024-07-16'),
(73, 20, '2024-06-26'),
(74, 43, '2024-07-12'),
(75, 24, '2024-06-29'),
(76, 34, '2024-06-29'),
(77, 8, '2024-06-16'),
(78, 15, '2024-06-05'),
(79, 22, '2024-06-02'),
(80, 38, '2024-07-06'),
(81, 15, '2024-07-08'),
(82, 15, '2024-06-01'),
(83, 5, '2024-07-16'),
(84, 41, '2024-06-04'),
(85, 15, '2024-06-05'),
(86, 3, '2024-07-26'),
(87, 22, '2024-06-05'),
(88, 33, '2024-06-16'),
(89, 18, '2024-07-13'),
(90, 32, '2024-06-14'),
(91, 35, '2024-06-09'),
(92, 47, '2024-07-30'),
(93, 37, '2024-07-07'),
(94, 31, '2024-06-16'),
(95, 31, '2024-07-22'),
(96, 27, '2024-06-13'),
(97, 7, '2024-06-07'),
(98, 43, '2024-06-28'),
(99, 23, '2024-06-28'),
(100, 27, '2024-06-30');

INSERT INTO barang (item_id, order_id, product_id, quantity) VALUES
(1, 1, 4, 1),
(2, 2, 11, 1),
(3, 2, 8, 1),
(4, 2, 7, 3),
(5, 2, 15, 1),
(6, 3, 6, 2),
(7, 3, 15, 1),
(8, 3, 3, 2),
(9, 3, 18, 1),
(10, 4, 18, 1),
(11, 5, 8, 1),
(12, 6, 16, 2),
(13, 6, 7, 2),
(14, 6, 2, 1),
(15, 6, 13, 1),
(16, 7, 9, 2),
(17, 7, 10, 2),
(18, 7, 18, 3),
(19, 7, 16, 1),
(20, 8, 10, 1),
(21, 8, 2, 3),
(22, 9, 11, 1),
(23, 10, 19, 2),
(24, 11, 2, 3),
(25, 11, 3, 1),
(26, 12, 20, 1),
(27, 13, 13, 1),
(28, 13, 19, 1),
(29, 14, 20, 1),
(30, 15, 19, 3),
(31, 15, 17, 2),
(32, 15, 9, 1),
(33, 15, 11, 1),
(34, 16, 13, 1),
(35, 16, 10, 2),
(36, 16, 11, 1),
(37, 17, 15, 3),
(38, 18, 3, 3),
(39, 19, 17, 2),
(40, 19, 5, 2),
(41, 20, 8, 2),
(42, 21, 6, 2),
(43, 21, 18, 3),
(44, 21, 10, 3),
(45, 22, 18, 2),
(46, 23, 5, 2),
(47, 24, 4, 3),
(48, 25, 9, 2),
(49, 25, 20, 1),
(50, 26, 7, 3),
(51, 26, 9, 3),
(52, 26, 16, 2),
(53, 27, 3, 3),
(54, 28, 9, 1),
(55, 28, 1, 2),
(56, 28, 5, 3),
(57, 28, 9, 1),
(58, 29, 18, 3),
(59, 29, 14, 3),
(60, 29, 1, 1),
(61, 29, 3, 3),
(62, 30, 18, 1),
(63, 30, 12, 3),
(64, 31, 14, 1),
(65, 31, 2, 2),
(66, 32, 2, 2),
(67, 32, 7, 3),
(68, 32, 8, 3),
(69, 33, 12, 3),
(70, 34, 20, 3),
(71, 34, 5, 1),
(72, 34, 6, 1),
(73, 34, 14, 1),
(74, 35, 11, 2),
(75, 35, 8, 2),
(76, 36, 4, 2),
(77, 36, 2, 2),
(78, 37, 7, 2),
(79, 37, 12, 2),
(80, 38, 8, 1),
(81, 38, 7, 2),
(82, 39, 9, 1),
(83, 39, 9, 2),
(84, 39, 17, 2),
(85, 40, 1, 1),
(86, 40, 9, 1),
(87, 40, 19, 2),
(88, 41, 4, 3),
(89, 42, 12, 3),
(90, 42, 11, 2),
(91, 42, 20, 3),
(92, 42, 4, 2),
(93, 43, 9, 1),
(94, 43, 14, 1),
(95, 44, 12, 2),
(96, 44, 3, 3),
(97, 45, 20, 2),
(98, 45, 4, 3),
(99, 45, 10, 3),
(100, 46, 14, 2),
(101, 46, 13, 3),
(102, 46, 10, 3),
(103, 47, 7, 2),
(104, 47, 13, 3),
(105, 48, 20, 3),
(106, 48, 10, 2),
(107, 49, 10, 2),
(108, 50, 14, 3),
(109, 50, 20, 3),
(110, 51, 15, 2),
(111, 51, 15, 3),
(112, 51, 7, 3),
(113, 52, 6, 3),
(114, 52, 3, 2),
(115, 52, 17, 3),
(116, 52, 20, 2),
(117, 53, 8, 3),
(118, 54, 8, 1),
(119, 54, 5, 1),
(120, 54, 2, 1),
(121, 55, 20, 1),
(122, 55, 15, 2),
(123, 55, 19, 1),
(124, 55, 13, 2),
(125, 56, 8, 1),
(126, 56, 1, 1),
(127, 56, 14, 1),
(128, 56, 6, 3),
(129, 57, 2, 3),
(130, 57, 8, 1),
(131, 57, 15, 1),
(132, 57, 15, 3),
(133, 58, 15, 3),
(134, 58, 17, 2),
(135, 58, 18, 2),
(136, 59, 16, 2),
(137, 59, 9, 1),
(138, 60, 17, 2),
(139, 60, 8, 2),
(140, 60, 15, 1),
(141, 61, 8, 2),
(142, 61, 11, 2),
(143, 61, 18, 1),
(144, 62, 5, 1),
(145, 62, 13, 3),
(146, 63, 7, 1),
(147, 63, 14, 2),
(148, 64, 18, 2),
(149, 64, 14, 1),
(150, 64, 7, 2),
(151, 65, 19, 3),
(152, 65, 1, 3),
(153, 65, 13, 2),
(154, 65, 1, 2),
(155, 66, 13, 2),
(156, 66, 18, 3),
(157, 66, 18, 3),
(158, 67, 16, 1),
(159, 67, 9, 2),
(160, 68, 1, 2),
(161, 68, 11, 3),
(162, 68, 13, 3),
(163, 68, 6, 2),
(164, 69, 20, 3),
(165, 69, 1, 2),
(166, 70, 3, 3),
(167, 71, 5, 2),
(168, 71, 6, 1),
(169, 71, 9, 2),
(170, 71, 11, 1),
(171, 72, 11, 2),
(172, 72, 13, 2),
(173, 72, 14, 2),
(174, 72, 3, 2),
(175, 73, 18, 1),
(176, 74, 8, 3),
(177, 74, 3, 3),
(178, 74, 2, 1),
(179, 75, 7, 1),
(180, 75, 20, 1),
(181, 76, 5, 2),
(182, 76, 4, 3),
(183, 77, 15, 3),
(184, 77, 9, 2),
(185, 78, 20, 3),
(186, 78, 4, 1),
(187, 79, 4, 3),
(188, 79, 1, 2),
(189, 79, 19, 3),
(190, 80, 13, 3),
(191, 80, 7, 1),
(192, 80, 19, 3),
(193, 80, 8, 1),
(194, 81, 20, 1),
(195, 81, 19, 1),
(196, 81, 12, 3),
(197, 82, 12, 1),
(198, 82, 17, 3),
(199, 82, 11, 1),
(200, 82, 14, 2),
(201, 83, 14, 2),
(202, 84, 5, 2),
(203, 84, 6, 3),
(204, 84, 17, 3),
(205, 84, 9, 3),
(206, 85, 15, 2),
(207, 85, 19, 2),
(208, 85, 11, 1),
(209, 85, 3, 2),
(210, 86, 8, 2),
(211, 86, 19, 3),
(212, 86, 13, 2),
(213, 86, 1, 2),
(214, 87, 6, 2),
(215, 87, 7, 2),
(216, 87, 9, 2),
(217, 88, 20, 3),
(218, 88, 9, 3),
(219, 88, 1, 3),
(220, 89, 3, 1),
(221, 89, 14, 2),
(222, 90, 16, 3),
(223, 90, 16, 2),
(224, 91, 3, 2),
(225, 92, 13, 3),
(226, 92, 8, 2),
(227, 93, 16, 3),
(228, 93, 17, 2),
(229, 93, 14, 3),
(230, 94, 12, 3),
(231, 94, 15, 2),
(232, 94, 10, 2),
(233, 95, 4, 3),
(234, 95, 7, 2),
(235, 96, 18, 3),
(236, 97, 7, 1),
(237, 97, 16, 2),
(238, 98, 4, 1),
(239, 98, 10, 1),
(240, 98, 12, 1),
(241, 99, 1, 3),
(242, 99, 18, 1),
(243, 99, 9, 1),
(244, 100, 18, 2);

select *
from customer c 

select customer_id, concat (first_name, ' ', Last_Name) as "Full Name"
from customer c	
group by customer_id
order by customer_id desc

--SOAL

--1. Tampilkan 10 pelanggan pertama.
--2. Tampilkan semua produk dengan harga lebih dari 5 juta.
--3. Tampilkan nama pelanggan dan tanggal dari setiap pesanan.
--4. Tampilkan semua pesanan beserta total item yang dibeli.
--5. Tampilkan total uang yang dihabiskan oleh setiap pelanggan.
--6. Produk apa yang paling banyak dibeli dan berapa total jumlahnya?
--7. Hitung jumlah pesanan per bulan.
--8. Produk apa yang paling sering dibeli di bulan Juni 2024?
--9. Tampilkan pelanggan yang pernah membeli lebih dari 10 barang dalam satu pesanan.
--10. Tampilkan produk yang belum pernah dibeli sama sekali.
--11. Tampilkan pelanggan yang belanja lebih dari 10 juta totalnya.
--12. Hitung rata-rata jumlah produk yang dibeli dalam setiap order.

--JAWAB
--1
select customer_id, concat (first_name, ' ', Last_Name) as "Full Name"
from customer
order by customer_id
limit 10;

--2
select product_id, product_name, price
from produk
where price > 5000000
order by product_id 

--3
select c.customer_id, concat (first_name, ' ', last_name) as "Full Name", p.order_date
from customer c
join pesan p
on c.customer_id = p.customer_id

--4
select p.order_id, concat (first_name, ' ', last_name) as "Full Name", SUM(b.quantity) as "total pesan"
from pesan p
join barang b
on p.order_id = b.order_id
join customer c
on c.customer_id = p.customer_id
group by p.order_id, c.first_name, c.last_name --kalau ada operator agregat maka harus ada group by
order by order_id

--5 Tampilkan total uang yang dihabiskan oleh setiap pelanggan.
select c.customer_id, concat (first_name, ' ', last_name) as "Full Name", p.order_id, SUM(b.quantity*pr.price) as "total_uang"
from customer c
join pesan p
on c.customer_id = p.customer_id
join barang b
on p.order_id = b.order_id
join produk pr
on b.product_id = pr.product_id
group by c.customer_id, p.order_id, c.first_name, c.last_name
order by total_uang

--6. Produk apa yang paling banyak dibeli dan berapa total jumlahnya?
select p.product_name, Sum(b.quantity) as "Total_Jumlah"
from produk  p
join barang b
on p.product_id = b.product_id
group by p.product_name
order by "Total_Jumlah" desc

--7. Hitung jumlah pesanan per bulan.
SELECT 
  TO_CHAR(order_date, 'YYYY-MM') AS bulan,
  COUNT(*) AS jumlah_pesanan
FROM pesan
GROUP BY TO_CHAR(order_date, 'YYYY-MM')
ORDER BY bulan;

--8. Produk apa yang paling sering dibeli di bulan Juni 2024?
select p.product_id, p.product_name, sum(b.quantity) as "total_jumlah"
from produk p
join barang b
on p.product_id = b.product_id
join pesan pe
on b.order_id = pe.order_id
where pe.order_date >= '2024-06-01' and pe.order_date <'2024-07-01'
group by p.product_id, p.product_name
order by total_jumlah desc
limit 1

--9. Tampilkan pelanggan yang pernah membeli lebih dari 10 barang dalam satu pesanan.
select c.customer_id, concat (first_name, ' ', last_name) as "Full Name", sum(b.quantity) as "total_barang"
from customer c
join pesan p
on c.customer_id = p.customer_id 
join barang b
on p.order_id = b.order_id
group by c.customer_id, c.first_name, c.last_name
having sum(b.quantity) > 10
order by total_barang

--10. Tampilkan produk yang belum pernah dibeli sama sekali.
SELECT 
    p.product_id, 
    p.product_name
FROM produk p
LEFT JOIN barang b ON p.product_id = b.product_id
WHERE b.product_id IS NULL;

--11. Tampilkan pelanggan yang belanja lebih dari 10 juta totalnya.
select c.customer_id, concat(first_name, ' ',last_name) as "Full_Name", sum(b.quantity*pr.price) as "Total"
from customer c
join pesan p
on c.customer_id = p.customer_id 
join barang b
on p.order_id = b.order_id 
join produk pr
on b.product_id = pr.product_id
group by c.customer_id, c.first_name, c.last_name
having sum(b.quantity*pr.price) > 10000000
order by sum(b.quantity*pr.price)

--12. Hitung rata-rata jumlah produk yang dibeli dalam setiap order.
select p.order_id, pr.product_name, avg(b.quantity)
from pesan p
join barang b
on p.order_id = b.order_id
join produk pr
on b.product_id = pr.product_id
group by p.order_id, pr.product_name


