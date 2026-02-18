use smartphones;
SELECT * FROM smartphones.smartphones_cleaned_v6;
SELECT model from smartphones.smartphones_cleaned_v6 limit 10;
SELECT brand_name from smartphones.smartphones_cleaned_v6;
SELECT count(brand_name)  from smartphones.smartphones_cleaned_v6;
SELECT DISTINCT brand_name from smartphones.smartphones_cleaned_v6;
SELECT brand_name from smartphones.smartphones_cleaned_v6;
SELECT DISTINCT brand_name from smartphones.smartphones_cleaned_v6;
SELECT distinct brand_name from smartphones.smartphones_cleaned_v6
WHERE PRICE>100000;
SELECT  brand_name, price from smartphones.smartphones_cleaned_v6;
SELECT  model, os, price from smartphones.smartphones_cleaned_v6;
SELECT os AS operating_system from smartphones.smartphones_cleaned_v6;
select * from smartphones.smartphones_cleaned_v6;
select model, SQRT(resolution_width*resolution_width + resolution_height*resolution_height) from smartphones.smartphones_cleaned_v6;
select model,  SQRT(resolution_width*resolution_width + resolution_height*resolution_height) AS PPI from smartphones.smartphones_cleaned_v6;
SELECT model, rating/10 from smartphones.smartphones_cleaned_v6;
select model from smartphones.smartphones_cleaned_v6
where brand_name ='Samsung' ;
select * from smartphones.smartphones_cleaned_v6
where brand_name = 'Samsung';
select * from smartphones.smartphones_cleaned_v6
where price > 50000;
select * from smartphones.smartphones_cleaned_v6
where price between 50000 and 100000;
select * from smartphones.smartphones_cleaned_v6
where price<25000 and rating>80;
select * from smartphones.smartphones_cleaned_v6
where brand_name = 'Samsung' and ram_capacity>8;
select * from smartphones.smartphones_cleaned_v6
where brand_name = 'Samsung' and processor_brand ='snapdragon';
select brand_name from smartphones.smartphones_cleaned_v6
where price>50000;
update smartphones.smartphones_cleaned_v6
set processor_brand= 'Mediatek_Dimensity'
WHERE processor_brand = 'mediatek';
delete from smartphones.smartphones_cleaned_v6
where primary_camera_rear>150;
SET SQL_SAFE_UPDATES = 0;
select* from smartphones.smartphones_cleaned_v6
where primary_camera_rear>150;
select max(price) from smartphones.smartphones_cleaned_v6;
select avg(price) from smartphones.smartphones_cleaned_v6;
select count(model) from smartphones.smartphones_cleaned_v6;
select max(price) from smartphones.smartphones_cleaned_v6
where brand_name = 'samsung' AND price = 110999;
select *  from smartphones.smartphones_cleaned_v6
where brand_name = 'samsung' AND price = 110999;
select avg(rating) from smartphones.smartphones_cleaned_v6
where brand_name = 'apple';
select count(*) from smartphones.smartphones_cleaned_v6
where brand_name = 'apple';
select count(distinct(brand_name)) from smartphones.smartphones_cleaned_v6;
select model, screen_size from smartphones.smartphones_cleaned_v6
where brand_name = 'Samsung' 
order by screen_size desc limit 5;
select model from smartphones.smartphones_cleaned_v6
order by num_front_cameras + num_rear_cameras desc;
select model, num_front_cameras + num_rear_cameras as 'total_cameras' 
from smartphones.smartphones_cleaned_v6
order by total_cameras desc;

select model 
ROUND (SQRT (resolution_width*resolution_width + resolution_height*resolution_height) / screen_size)  as 'ppi'
from smartphones.smartphones_cleaned_v6
order by ppi desc;

SELECT * FROM smartphones.smartphones_cleaned_v6;

SELECT max(battery_capacity) FROM smartphones.smartphones_cleaned_v6;

SELECT model, battery_capacity FROM smartphones.smartphones_cleaned_v6
order by battery_capacity desc limit 2;

SELECT model, battery_capacity FROM smartphones.smartphones_cleaned_v6
order by battery_capacity desc limit 1,1;

SELECT model, rating from smartphones.smartphones_cleaned_v6
order by rating asc limit 1;

SELECT model, rating from smartphones.smartphones_cleaned_v6
order by model asc, rating desc ;

SELECT brand_name, count(*)
FROM smartphones.smartphones_cleaned_v6
group by brand_name
order by brand_name desc;

SELECT brand_name, count(*) AS 'num_phones' , 
ROUND(avg(price)) AS 'avg_price', 
max(rating) AS 'max_rating',
avg(screen_size) AS 'avg screen_size',
avg(battery_capacity) AS 'avg battery_capacity'
FROM smartphones.smartphones_cleaned_v6
group by brand_name
order by num_phones desc;

SELECT brand_name,count(*) AS 'num_phones',
avg(price) AS 'avg_price',
avg(rating) as 'avg_rating',
has_nfc AS 'NFC'
from smartphones.smartphones_cleaned_v6
group by brand_name
;

select brand_name, 
processor_brand, 
count(*) as 'num_phones',
avg(primary_camera_rear) as 'rear_camera'
from smartphones.smartphones_cleaned_v6
group by brand_name, processor_brand;

select brand_name, price
from smartphones.smartphones_cleaned_v6
group by brand_name, price
order by price desc limit 5;

Select brand_name, round(avg(screen_size)) as 'size'
from smartphones.smartphones_cleaned_v6
group by brand_name
order by brand_name asc;

select has_5g, 
avg(price) as 'mobile_price'
from smartphones.smartphones_cleaned_v6
group by has_5g
;
select brand_name, count(*) as name
from smartphones.smartphones_cleaned_v6
where has_nfc='True'
group by brand_name;

SELECT * FROM smartphones.smartphones_cleaned_v6;

select brand_name, has_5g,
avg(price) as 'mobile_price'
from smartphones.smartphones_cleaned_v6
where brand_name='Samsung'
group by has_5g;

select model, price
from smartphones.smartphones_cleaned_v6
order by price desc;

select brand_name,
count(*) as count,
avg(rating) as avg_rating 
from smartphones.smartphones_cleaned_v6
group by brand_name
having count > 20
order by count desc limit 5;

select brand_name,
count(*) as count,
avg(ram_capacity) as avg_ram
from smartphones.smartphones_cleaned_v6
where refresh_rate >90
group by brand_name
having count > 10
order by count desc limit 3











