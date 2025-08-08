use ACCIDENT
SELECT * FROM road_accident
-- CY CASUALTIES
SELECT SUM(number_of_casualties) AS CY_casualties FROM road_accident
WHERE YEAR(accident_date)='2022'
-- CY ACCIDENTS
SELECT COUNT(distinct accident_index) as CY_accidents
from road_accident
where year(accident_date)='2022'
-- CY FATAL CASUALTIES
SELECT SUM(number_of_casualties) AS CY_casualties FROM road_accident
WHERE accident_severity='Fatal'
-- CY SERIOUS CASUALTIES
SELECT SUM(number_of_casualties) AS CY_casualties FROM road_accident
WHERE year(accident_date)='2022' and accident_severity='Serious'
-- CY SLIGHT CASUALTIES
SELECT SUM(number_of_casualties) AS CY_casualties FROM road_accident
WHERE year(accident_date)='2022' and accident_severity='Slight'
SELECT SUM(number_of_casualties) AS CY_casualties FROM road_accident
WHERE accident_severity='Slight'

select CAST(SUM(number_of_casualties) as decimal(10,2)) *100/
(select CAST(sum(number_of_casualties) as decimal(10,2)) from road_accident) as PCT
from road_accident
where accident_severity='Slight'

select CAST(SUM(number_of_casualties) as decimal(10,2)) *100/
(select CAST(sum(number_of_casualties) as decimal(10,2)) from road_accident) as PCT
from road_accident
where accident_severity='Serious'

select CAST(SUM(number_of_casualties) as decimal(10,2)) *100/
(select CAST(sum(number_of_casualties) as decimal(10,2)) from road_accident) as PCT
from road_accident
where accident_severity='Fatal'

select distinct vehicle_type from road_accident
select * from road_accident
select
  case
      when vehicle_type IN ('Agricultural vehivle') then 'Agricultural'
      when vehicle_type IN ('Car','Taxi/Private hire car') then 'Car'
      when vehicle_type IN ('Motorcycle 125cc and under','Motorcycle 50cc and under','Motorcycle over 500cc','Motorcycle over 125cc and up to 500cc') then 'Motorcycle'
      when vehicle_type IN ('Bus or coach (17 or more pass seats)','Minibus (8 - 16 passenger seats)') then 'Bus'
      when vehicle_type IN ('Goods 7.5 tonnes mgw and over','Goods over 3.5t. and under 7.5t') then 'Van'
      else 'Others'
 end as 'vehicle_group',
 sum(number_of_casualties) as CY_Casualties
 From road_accident
 --WHERE YEAR(accident_date)='2022'
 GROUP BY
  CASE
      WHEN vehicle_type IN ('Agricultural vehivle') THEN 'Agricultural'
      WHEN vehicle_type IN ('Car','Taxi/Private hire car') THEN 'Car'
      WHEN vehicle_type IN ('Motorcycle 125cc and under','Motorcycle 50cc and under','Motorcycle over 500cc','Motorcycle over 125cc and up to 500cc') THEN 'Motorcycle'
      WHEN vehicle_type IN ('Bus or coach (17 or more pass seats)','Minibus (8 - 16 passenger seats)') THEN 'Bus'
      WHEN vehicle_type IN ('Goods 7.5 tonnes mgw and over','Goods over 3.5t. and under 7.5t') THEN 'Van'
      ELSE 'Others'
  END;

  --cy casualties by monthly trend
  select DATENAME(month,accident_date) as month_name,sum(number_of_casualties)
  from road_accident
  where accident_date='2022'
  group by DATENAME(month,accident_date)