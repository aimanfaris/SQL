create table triangels (
A int,
B int,
C int
);

insert into triangels(A, B, C)
values (20, 20 , 23),
(20, 20, 20),
(20, 21, 22),
(13, 14, 30);

select *
from triangels 

select A, B, C,
case
	when a+b <= c or b+c <= a or a+c <= b then 'not a triangle'
	when a=b or b=c then 'equilateral'
	when a=b or b=c or c=a then 'isosceles'
	else 'scalane'
end as tipe_triangels 
from triangels;
