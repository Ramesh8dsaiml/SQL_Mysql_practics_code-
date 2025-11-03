use world;
select * from city;
select * from country;
select * from countrylanguage;
  select * from city,country , countrylanguage;
  
select gnp , LifeExpectancy  from country;

select country_pop,Continent,Region,
SurfaceArea,Country_Pop,
LifeExpectancy,GNP 
from country;

select Country_name,Continent,Region,
SurfaceArea,Country_Pop, round(Country_pop/SurfaceArea,0) as Pop_den,
round(GNP * 1000000/Country_Pop,0) as GNP_Per_Capita
from country;


select Country_name,Continent,Region,
SurfaceArea,Country_Pop, Country_pop/SurfaceArea as Pop_den,
round(GNP * 1000000/Country_Pop,0) as GNP_Per_Capita
from country;



