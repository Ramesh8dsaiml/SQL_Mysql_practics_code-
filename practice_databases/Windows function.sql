# String Functions

# Concat,Length, Left/Right, Upper/Lower, Substring, Replace, Trim, Reverse 

use sakila;
select * from actor;

select actor_id, first_name,last_name, concat(first_name,'  ',last_name) as Full_name
from actor;

## Firstname - 3/4/5 and last name 1/2/3
select actor_id, first_name,last_name, concat(substring(first_name,-3,3),substring(last_name,2,4)) as Pass
from actor;

select first_name,length(first_name) as Len from actor;

select * from address;
select district,upper(district) Upper_Dis,lower(district) as Low_Dis 
from address;

select first_name,last_name, left(first_name,2) L1,right(last_name,3) as L2 from actor;

select trim('    Saurabh    ') as Name;
select reverse('saurabh') Rev_Name;

select * from customer;
select first_name,last_name, email, lower(replace(email,'.org','.in')) as Email
from customer;

#### WINDOWS FUNCTIONS IN SQL

## Rownumber, Rank, Dense rank, Lag and Lead, Ntile

select * from rental;

use world;

select * from city;
select * from country;

select *,
row_number() over(order by LifeExpectancy desc) as Row_Num_LE,
row_number() over(order by country_code) as Row_Num_CC
from country;

select ID,City_name,CountryCode,District, City_Pop,
rank() over(order by District desc) as Rank_,
dense_rank() over(order by District desc) as DenseRank_,
row_number() over(order by district desc) as Row_num
from city;

