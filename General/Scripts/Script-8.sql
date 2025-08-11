create table muda_mudi (id_pemuda int,
nama_pemuda varchar (30),
rt varchar (4),
jabatan varchar (15),
status boolean
);

insert into muda_mudi (id_pemuda,
nama_pemuda,
rt,
jabatan,
status)

values (1, 'aiman', '02', 'anggota', 'TRUE'),
(2, 'galuh', '02', 'anggota', 'TRUE'),
(3, 'dika', '01', 'anggota', 'TRUE');

select *
from muda_mudi;

SELECT COUNT(*) FROM muda_mudi;

drop table muda_mudi



