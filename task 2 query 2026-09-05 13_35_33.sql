#nomor 1 Filter Pelanggan Nama Unik
select distinct customer_name
from showroom_car.datashowroom;

#nomor 2 Rekap Transaksi Kredit
select order_id, branch, total_sales
from showroom_car.datashowroom
where payment_type = 'Kredit';

#nomor 3 Pembelian Quantity terbanyak
select*
from showroom_car.datashowroom
order by quantity desc
limit 5;

#nomor 4 Model Mobil 'Hitam Metalik'
select distinct product_name
from showroom_car.datashowroom
where color = 'Hitam Metalik'

#nomor 5 Komposisi Metode
select payment_type, 
count(*) as jumlah_transaksi
from showroom_car.datashowroom
group by payment_type
order by jumlah_transaksi desc;

#nomor 6 Evaluasi Margin
SELECT 
category, 
AVG(discount) AS rata_rata_diskon
FROM showroom_car.datashowroom
GROUP BY category
ORDER BY rata_rata_diskon DESC;

#nomor7 Filter Pendapatan
select 
branch, 
sum(total_sales) as total_pendapatan
from showroom_car.datashowroom
group by branch
having sum(total_sales) > 50000000000
order by total_pendapatan desc;

#nomor 8 Investigasi Diskon
select order_id, product_name, discount
from showroom_car.datashowroom
where discount > (
  select avg(discount) 
  from showroom_car.datashowroom
);

#nomor 9 Pendapatan Kategori
select category,
avg(total_sales) as rata_rata_sales
from (
  select category, total_sales, status
  from showroom_car.datashowroom
  where status = 'completed'
)
group by category;

#nomor 10 Model Mobil Terlaris
with total_transaksi as(
  select product_name,
  count(*) as jumlah_transaksi
  from showroom_car.datashowroom
  group by product_name
)
select product_name, jumlah_transaksi
from total_transaksi
order by jumlah_transaksi desc
limit 3;








