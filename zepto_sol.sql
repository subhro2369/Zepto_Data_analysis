drop table if exists zepto;

create table zepto_db(
sku_id SERIAL Primary key,
category varchar(120),
name varchar(150) not null,
mrp numeric(8,2),
discountPercent numeric(5,2),
availableQuantity Integer,
discountedSP numeric(8,2),
weight integer,
outOfStock boolean,
quantity Integer

)
select  distinct category from zepto

--product in stock

select OutOfStock,count(sku_id) from zepto
group by Outofstock

--product names which are present more than one in sku

select name,count(sku_id) as "no of sku"
 from zepto
 group by name
 having count(sku_id)>1
 order by count(sku_id) desc;

 --data cleaning

 select * from zepto
 where mrp = 0 or discountedSP=0




delete from zepto
where mrp=0

update zepto
set mrp= mrp/100.0,
discountedSP = discountedSP/100.0

select * from zepto

--top 10 best value products based on discounted percentage

select name, discountpercent
from zepto
order by discountpercent desc
limit 10;

--product with high MRp but out of stock

select distinct name,mrp,outofstock from zepto
where outofstock = true
order by mrp desc
limit 10;


--revenue of each category

select category,sum(discountedsp * quantity) as revenue from zepto
group by category
order by revenue desc;

--mrp greater than 500 and disc less than 10

select distinct name, mrp,discountpercent 
from zepto
where mrp>500 and discountpercent <10
order by discountpercent desc;

--top 5 category with highest average discount percnt

select *from zepto
select category, avg(discountpercent) as avg_discount 
from zepto
group by category
order by avg_discount desc
limit 5;

--price per gram for product avobe 100g and sort by best value

SELECT distinct name,discountedsp,weight,
discountedsp / weight as price
from zepto
where weight > 100
order by price desc;


--group product into category low medium high
select distinct name, weight,
case when weight <1000 then 'Low'
	when weight <5000 then 'medium'
	else 'bulk'
	end as weight_cat
from zepto;

select * from zepto





