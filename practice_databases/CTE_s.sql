use world;
use sakila;

select * from city;
select * from country;
select * from countrylanguage;

### Fetch data of no of cities against every country

## Step 1 - Create aggregation on city table (No of Cities against evey countrycode)
## Step 2 - Join this temporary table with country table to fetch no of cities
select Countrycode, count(City_name) as No_Of_Cities 
from city;

select Countrycode, count(City_name) as No_Of_Cities 
from city
group by countrycode;



with Agg_City_Data as
(select Countrycode, count(City_name) as No_Of_Cities 
from city
Group by CountryCode)
select Country_Name, Continent, Country_Code, No_of_Cities
from country c Left join Agg_city_Data acd
on c.country_code = acd.Countrycode;

With Languages as(
select Countrycode, count(Language) as No_Of_Languages 
from countrylanguage
Group by CountryCode)
select Country_code, Country_name, Continent, No_of_Languages
from country c join Languages l
on c.country_code = l.countrycode;

with Agg_City_Data as
(select Countrycode, count(City_name) as No_Of_Cities 
from city
Group by CountryCode), Languages as(
select Countrycode, count(Language) as No_Of_Languages 
from countrylanguage
Group by CountryCode)
select Country_Name, Continent, Country_Code, No_of_Cities, No_of_Languages
from country c Left join Agg_city_Data acd
on c.country_code = acd.Countrycode
left join languages l
on c.country_code = l.countrycode
;

