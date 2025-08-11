create table library_regitrations (
id int primary key,
name varchar (50),
age int,
registration_date date
);

--awas typooo

insert into library_regitrations(id, name, age, registration_date)
values (1, 'Alice', 28, '2023-01-15'),
    (2, 'Bob', 35, '2022-09-10'),
    (3, 'Charlie', 22, '2022-10-20'),
    (4, 'David', 31, '2022-12-05'),
    (5, 'Eva', 24, '2023-02-28'),
    (6, 'Frank', 29, '2022-11-15'),
    (7, 'Grace', 26, '2023-04-10'),
    (8, 'Hank', 32, '2022-10-20'),
    (9, 'Ivy', 23, '2022-08-15'),
    (10, 'Jack', 27, '2022-08-15');

select * 
from library_regitrations;

select * 
from library_regitrations ls
order by name

select * 
from library_regitrations ls
order by name desc;

select * 
from library_regitrations ls
order by age;

select * 
from library_regitrations ls
order by age desc;

select *
from library_regitrations 
order by registration_date;

select *
from library_regitrations 
order by registration_date desc;

-- order by menggunakan lebih dari 1 kolom
select *
from library_regitrations 
order by registration_date desc, name, age, id ;

-- drop table / hapus tabel
drop table library_registration ;
