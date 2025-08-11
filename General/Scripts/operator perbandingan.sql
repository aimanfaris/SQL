-- sama dengan
select 1 = 1;

select 1 = 2;

select *
from actor a 
where first_name = 'John' 

--tidak sama dengan 
select 1 != 1;

select 1 != 2;

select 1 <> 2;

select *
from address a 
where district <> 'Texas'

--lebih besar
select title
from film f
where title > '10'

--lebih besar dari sama dengan
select title, length
from film f 
where length >= '60'

--lebih kecil
select payment_id, customer_id, amount
from payment p 
where amount < '5.00'

--lebih kecil dari sama dengan 
select payment_id, customer_id, amount
from payment p 
where amount <= '3.00'