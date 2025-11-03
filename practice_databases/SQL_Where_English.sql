###filtering data 
###where&having
use world;
select * from city;
select * from country;
select * from countrylanguage;

select * from city
where city_pop >500000;

select * from city
where city_pop >=500000;

select * from city
where city_pop =500000;

select * from country;

select country_name , continent  , region , lifeexpectancy 
 from country
 where lifeexpectancy < 7000;
 ;
 
 select country_name , continent  , region , lifeexpectancy 
 from country
 where lifeexpectancy % 7000;
 ;

select country_name , continent  , region , lifeexpectancy  as  Le 
 from country
 where lifeexpectancy < 7000
 order by le asc
 ;
 ### thes are relational  operators ,<>,<= ,>= ,=><
 
 select country_name , continent  , region , lifeexpectancy  as  Le 
 from country
 where lifeexpectancy=70
 order by le asc
;

select country_name , continent  , region , lifeexpectancy  as  Le 
 from country
 where lifeexpectancy <> 70
 ;
 select * from country;

select * from country;
 select country_name , continent ,  region , surfacearea , lifeexpectancy as la
 from country
 where country_name > "india"
 order by la ;
 
###logical operators AND /OR
 
 
 
 
 select * from country;
 select country_name , continent ,  region , surfacearea , lifeexpectancy as la
 from country
 where continent > "india" and  country_pop >10000000
 ;

select * from country;
 select country_name , continent ,  region , surfacearea , lifeexpectancy as la
 from country
 where continent > "india" or  country_pop >10000000
 ;
 
 select * from country;
 select country_name , continent ,  region , surfacearea , lifeexpectancy as la
 from country
 where continent > "india" and   country_pop ="asia" and region >"africa"
 ;
 
 select * from country;
 select country_name , continent ,  region , surfacearea , lifeexpectancy as la
 from country
 where continent > "india" or   country_pop ="asia" or region >"africa"
 ;
 
 ### windows functions 
 use world;
 select * from  country;
 
 ##row number

select country_name,continent from country;

select row_number() over  (partition by continent order by country_name) as row_num , country_name,continent  from country ;
select rank() over  (partition by continent order by country_name) as row_num , country_name,continent  from country ;
select rank() over  (partition by continent order by lifeexpectancy) as row_num , country_name,continent  from country ;


select row_number() over (partition by continent order by country_name) as row_num , 
rank() over  (partition by continent order by lifeexpectancy) as row_num , country_name,continent  from country;
###Ntile
select *,ntile(4) over (order by city_pop) as pop_cat from city;
select * from city;
select Country_name,Country_Pop, lead(Country_Pop,2) over (Order by Country_Pop desc) as Previous_Pop from country;

## Numeric Functions

select abs(-32) as Abs_Value;
select abs(4) ;
select abs(-25) AS  abs_values;
select abs(25)  as abs_values;

select ceil(-7.6);
select ceil (5.2);


select floor(-7.6);
select floor(3.4);

select round(23.237534534,2);

select mod(32,10);

select power(9,2);
select power(8,2);

select exp(3);
select exp(2);

use world ;

select * from city;
select * from country;
select * from countrylanguage;

###display  details all  the cities  with pop  greater then average pop  of all cities  mentioned 
### single row subquery

select avg(city_pop) from city;

select * from city
where city_pop>=045;

select * from city
where city_pop>= ( select avg(city_pop) from city);

### mulitple row  
 ### display the data all cities  wich blongs to  continent aisa 
 
  select * from city
  where  continent ="aisa";




