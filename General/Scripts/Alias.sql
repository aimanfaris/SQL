--menulis alias menggunakan as 
select 
title as judul,
rental_rate as harga_sewa
from film;

--menulis alias tanpa menggunakan as
select 
title judul,
rental_rate harga_sewa
from film;

--menulis alias menggunakan tanda petik 
select
title "Judul",
rental_rate "Harga_sewa"
from film;

--menulis alias untuk nama kolom 
select 
f.film_id as id_film,
f.title as judul_film,
f.rental_duration as harga_sewa,
f.release_year as tahun_rilis,
c.category_id as kategori_film
from film as f
join film_category fc
on f.film_id = fc.film_id 
join category c
on fc.category_id = c.category_id ;

--menggunakan alias bersama fungsi agregat (SUM, MIN,MAX, AVG, COunt)
select
sum (amount) total_pendapatan,
count (*) jumlah_transaksi,
min (amount) pembayaran_minimum,
max (amount) pembayaran_maksimal,
avg (amount) rata_rata
from payment p;

--menggunakan alias pada SUBQUERY 
select 
	*
from(select
*
from film f
join film_category fc 
on f.film_id = fc.film_id
join category c
on fc.category_id = c.category_id
where f.length >= 60) as film_data_60

--belajar sendiri
select 
address_id "Kode pos",
postal_code "kode_pos",
phone "Telephone"
from address
limit 5;

--belajar sendiri
select
fa.actor_id "nomor actor",
i.film_id "nomor film",
i.inventory_id "nomor inventori",
i.store_id "nomor toko"
from film_actor "fa"
join inventory "i"
on fa.film_id = i.film_id 


select 
a.address_id as "nomor address",
a.district as "kecamatan",
a.postal_code as "kode pos",
a.phone as "nomor hp",
c.country_id as "nomor negara",
c.country as "asal negara",
s.store_id as "nomor toko",
s.last_update as "terakhir diubah"
from address a
join store s on a.address_id = s.address_id 
join city ci on a.city_id = ci.city_id 
join country c on ci.country_id = c.country_id


SELECT 
    a.address_id AS "nomor address",
    a.district AS "kecamatan",
    a.postal_code AS "kode pos",
    a.phone AS "nomor hp",
    c.country_id AS "nomor negara",
    c.country AS "asal negara",
    s.store_id AS "nomor toko",
    s.last_update AS "terakhir diubah"
FROM address a
JOIN store s ON a.address_id = s.address_id 
JOIN city ci ON a.city_id = ci.city_id 
JOIN country c ON ci.country_id = c.country_id;

SELECT
    inv.inventory_id AS "nomor inventory",
    inv.film_id AS "nomor film",
    inv.store_id AS "nomor toko",
    str.manager_staff_id AS "nomor manager",
    str.address_id AS "nomor address",
    rent.rental_id AS "nomor rental",
    rent.customer_id AS "nomor kastamer",
    pay.staff_id AS "nomor staff"
FROM inventory inv
JOIN store str ON inv.store_id = str.store_id
JOIN rental rent ON inv.inventory_id = rent.inventory_id
JOIN payment pay ON rent.customer_id = pay.customer_id;





