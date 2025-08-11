--belajar catatan "alias mending menggunakan as dan petik"
select 
inv.inventory_id as "nomor in",
inv.film_id as "nomor film",
inv.store_id as "nomor toko",
str.manager_staff_id as "nomor mng",
str.address_id as "nomor ad",
rent.rental_id as "nomor ren",
rent.customer_id as "csid",
pay.staff_id as "staid"
from inventory inv
join store str on inv.store_id = str.store_id 
join rental rent on inv.inventory_id = rent.inventory_id 
join payment pay on rent.customer_id = pay.customer_id
limit 5;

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
JOIN payment pay ON rent.customer_id = pay.customer_id
limit 5;