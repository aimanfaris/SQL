--menampilkan tabel actor
select *
from actor;

--menampilan first name dan last name dari tabel actor
select first_name, last_name
from actor a ;

--menampilkan nama actor yang bernama nick
select *
from actor a
where first_name = 'Nick'; 
