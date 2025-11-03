use world;
select * from country;
select * from city;
select * from countrylanguage;

select count(distinct Countrycode) from city;
select count(distinct Country_code) from country;
select count(distinct Countrycode) from countrylanguage;

select ID,City_Name,CountryCode,District, City_Pop,Country_name from 
country inner join city
on
city.countrycode = country.country_code;

use world;

select Country_Code, Country_name, count(distinct City_Name) as No_of_Cities
from country co left join city ci
on
co.country_code = ci.countrycode
group by country_code;

select Country_Code, Country_name, count(distinct City_Name) as No_of_Cities
from city ci right join country co
on
co.country_code = ci.countrycode
group by country_code;

