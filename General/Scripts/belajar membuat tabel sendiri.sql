create table ras(
id_nama serial primary key,
nama_depan varchar (30),
nama_belakang varchar (30),
rt varchar (3),
rw varchar (3),
is_active boolean,
pekerjaan varchar (20),
nomor_hp varchar (15),
tahun_masuk date,
tahun_keluar date
);

insert into ras (nama_depan, nama_belakang, rt, rw, is_active, pekerjaan, nomor_hp, tahun_masuk, tahun_keluar)
values ('galuh', 'setiawan', '02', '03', true, 'mahasiswa', '089123456789', '2019-12-12', '2029-12-12'),
('dika', 'ariyanto', '01', '03', true, 'mahasiswa', '089123456789', '2019-12-12', '2029-12-12'),
('abib', 'israna', '01', '03', true, 'mahasiswa', '089123456789', '2019-12-12', '2029-12-12');



select * 
from ras;

delete from ras 
where id_nama = '1'

insert table

update ras
set pekerjaan = 'pelajar'
where id_nama = 3





drop table ras;