create database zepto_db;
use zepto_db;

create table  zepto(
sku_id serial primary key,
category VARCHAR(120),
name varchar(150) not null,
MRP numeric(10,2),
discountpercent numeric(5,2),
availablequanlity integer,
discountedsellingprince numeric(8,2),
weightingms integer,
outofstock boolean,
quantity integer );

select * from zepto;

select count(*) from zepto;

## whice products generate the highest revenue ?
select name , sum(discountedsellingprice * quantity ) as total_revenue 
from zepto 
group by name
order by total_revenue;

## find the top 10 products with the highest discount ?
 select name , max(discountedsellingprice) as products_highest_discount from zepto 
 group by name 
 order by products_highest_discount limit 10;
 
 ## calculate the actual discount amount ?
  
select name,mrp ,discountedsellingprice,
mrp - discountedsellingprice as discount_amount
from zepto;

## which category has the highest average discount ?

select category,round( avg(discountedsellingprice),2)as average_discount
from zepto 
group by Category
order by average_discount desc ;

## find out of stock products 

select name , category from zepto 
where outOfStock + true limit 10 ;

## calculation stock value by category

select  Category, sum(availablequantity * discountedsellingprice) as inventory_value from zepto
group by  Category
order by inventory_value
asc ;
