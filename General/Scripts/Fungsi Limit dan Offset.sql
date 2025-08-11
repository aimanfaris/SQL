--mengambil lima baris pertama
select *
from address a 
limit 5;

--mengambil 3 baris dari bawah
select *
from address a 
order by address_id desc
limit 3;

--mengambil 5 baris setelah baris ke 6
select *
from address a 
offset 6
limit 5;
