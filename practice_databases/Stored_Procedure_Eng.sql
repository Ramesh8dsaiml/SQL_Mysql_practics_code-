use world;

## Database Objects

create view CountryData as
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

select * from countrydata;

### Stored Procedures

Delimiter //

Create Procedure Above_Avg_Pop_Countries ()
Begin
select * from country c1
where Country_Pop > (select avg(Country_Pop) from country c2
where c1.Continent = c2.Continent);
End //

Delimiter ;

Call Above_Avg_Pop_Countries();

Delimiter //
Create Procedure Cont_Countries (In Continent Char(20))
Begin
select * from country c
where c.Continent = Continent;
End //

Call Cont_Countries ('Africa');

Delimiter //
Create Procedure GNP_Filter (In Continent Char(20), In GNP INT)
Begin
select * from country c
where c.Continent = Continent
and
c.GNP >= GNP;
End //

Call GNP_Filter('Africa',10000);