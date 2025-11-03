use world;
use sakila;
select * from country;
select * from country
where continent = "Asia" or continent = "Africa" or continent = "Europe";

select * from country
where continent = "Asia" and continent = "Africa" or continent = "Europe";

## In operator - Multiple Conditions but opn the same column.
select * from country
where continent in ("Asia","Africa","Europe");

## Between Operator
select Country_name, Continent, LifeExpectancy from country
where LifeExpectancy between 40 and 60
order by LifeExpectancy;

select Country_name, Continent, LifeExpectancy from country
where LifeExpectancy between 50 and 60 and 80 and 90 and 100 or 400
order by LifeExpectancy;


select * from country
where Country_name between "China" and "Iran"
order by Country_name;

select * from Country
order by Country_name;

use sakila;
select * from city;
select * from actor;
select * from address;
select * from category;
select * from country;

select * from customer;

select * from film;

select * from film_actor;
select * from film_category;
select * from film_text;
select * from inventory;
select * from language;
select * from payment;
select * from rental;
select * from staff;
select * from store;


select * from film;

select * from film
where title like "Z%"; ## % means any number of charecters

select * from film
where title like "A%";

select * from film
where title like "s%";

select * from film
where title like "A%";

select * from film
where title like "Z%";

select * from film
where title like "T%";

select * from film
where title like "W%";

select * from film
where title like "%A%";

select * from Film
where special_features like "%Deleted Scenes%";

select * from film
where description like "%Drama%";

select * from film
where description like "%moose%";

select * from film
where title like "_____a"; ## Underscore indicates fixed no of charecters.

select * from actor
where first_name like "%____e";

select * from actor
where first_name like "%____W";

select * from actor
where first_name like "%____R";

select * from actor
where first_name like "%___e";

select * from actor
where first_name like "%_______________________________________________________e";

select * from actor
where first_name like "____e%";

use world ;
select * from city;
select avg(city_pop) from city;

select  city_name, district , city_pop,
if(city_pop > 350468  ,"above globle avg","blow global  avg") as pop_status
from city;

 select 
if(city_pop > 350468  ,"above globle avg","blow global  avg") as pop_status,
count(city_name) as no_of_cities
from city
group by pop_status;

select * from country;
select country_name ,  continent , indepyear,  ifnull(indepyear,0) as  new_iondep_year
from country;

select * from country;
select country_name , continent , gnp , gnpold , ifnull(gnp , gnpold) as check_gnp 
from country;

select * from country;

select * from city;
###blow  50000, 50000-300000,300000-1000000 , >1000000

select city_name , city_pop,
case
when  city_pop <=50000 then " low "
when city_pop  between 50000 and 300000 then "med"
when city_pop  between 300000 and 1000000 then "high"
else "very high"

end  as pop_cat
from city;

select 
case
when  city_pop <=50000 then " low "
when city_pop  between 50000 and 300000 then "med"
when city_pop  between 300000 and 1000000 then "high"
else "very high"

end  as pop_cat,
count(city_name) as no_of_cities
from city
group by pop_cat;

select 
case
when  city_pop <=50000 then " low "
when city_pop  between 50000 and 300000 then "med"
when city_pop  between 300000 and 1000000 then "high"
else "very high"

end  as pop_cat,
count(city_name) as no_of_cities,
round(count(city_name)*100/4079,2 )as per_of_cities
from city
group by pop_cat;




