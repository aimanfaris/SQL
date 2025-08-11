select *
from sales_records

-- 1. Tampilkan semua data penjualan dari negara "Iran".
select *
from sales_records 
where "Country" = 'Iran' -- "Country" case sensitive jadi harus pake petik untuk memanggil kolomnya mugki karena import dari csv 

--2. Hitung total Units Sold untuk produk bertipe "Clothes".
select "Item Type", sum("Units Sold") as total, count(*) as jumlah_tipe_clothes
from sales_records sr 
where "Item Type" = 'Clothes'
group by "Item Type"

--3. Tampilkan 5 transaksi dengan Total Profit tertinggi.
select "Item Type", "Total Profit"
from sales_records sr 
order by "Total Profit" desc
limit 5

--4. Tampilkan semua transaksi yang dilakukan melalui Sales Channel "Online".
select *
from sales_records sr 
where "Sales Channel" = 'Online'

--5. Tampilkan data transaksi dengan Order Priority “High”.
select *
from sales_records sr 
where "Order Priority" = 'H'
order by "Region"

--6 Hitung total Total Revenue dan Total Profit untuk setiap Region
select "Region", sum("Units Sold" * "Unit Price") as revenue
from sales_records
group by "Region"
order by revenue 

--7 Tampilkan jumlah transaksi berdasarkan Order Priority.
select "Order Priority", sum("Order ID") as jumlah_transaksi
from sales_records sr 
group by "Order Priority"
order by jumlah_transaksi

--8. Tampilkan 3 negara dengan rata-rata Unit Cost tertinggi.
select "Country", avg("Unit Cost") as rata_rata_Cost
from sales_records sr 
group by "Country"
order by rata_rata_Cost desc
limit 3

--9. Hitung total Total Profit untuk setiap Item Type, dan urutkan dari yang paling tinggi.
select "Item Type", "Total Profit"
from sales_records sr 
order by "Total Profit" desc

--10. Tampilkan selisih hari antara Order Date dan Ship Date untuk setiap transaksi.
SELECT 
  "Item Type", 
  "Order ID", 
  CAST("Ship Date" AS DATE) - CAST("Order Date" AS DATE) AS days_to_ship --CAST digunakan untuk mengubah teks menjadi ttipe date
FROM sales_records sr;

--11. Tampilkan data penjualan pada bulan Januari 2015.
select *
from sales_records sr 
where "Order Date" >= '1/1/2015' and "Order Date" <= '1/31/2015'

--check
select count("Order Date")
from sales_records sr 
where "Order Date" >= '1/1/2015' and "Order Date" <= '1/31/2015'

 



