CREATE DATABASE toko_online;

CREATE TABLE ciki (
    id_produk int PRIMARY KEY,
    nama_produk VARCHAR(100) NOT NULL,
    kategori VARCHAR(50),
    harga DECIMAL(10,2),
    stok INT
);

INSERT INTO ciki (id_produk, nama_produk, kategori, harga, stok) VALUES
(1, 'Laptop ASUS ROG', 'Elektronik', 15000000.00, 10),
(2, 'Kemeja Putih', 'Pakaian', 150000.00, 50),
(3, 'Mouse Wireless', 'Aksesoris', 75000.00, 100);

select *
from ciki

select sum(harga*stok)
from ciki
where nama_produk ='Mouse Wireless'

select nama_produk 
from ciki 
where stok > 25

update ciki
set harga = 200000
where id_produk = 1


