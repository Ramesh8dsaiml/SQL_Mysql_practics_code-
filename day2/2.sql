use world;
select * from city;
select * from country;
select * from countrylanguage;
###display the data order by  

select * from country;

select code , name,Region , SurfaceArea , GNP,LocalName from country;
select code , name, Population  ,  Continent,GovernmentForm ,Capital from country;
select code , name ,HeadOfState , code2, GNPOld from country
order by name asc;

select code , name ,HeadOfState , code2, round(GNPOld/2)  from country

order by name asc;

;
 ###data filtering 
 ###where & havingg

 
