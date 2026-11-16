--q04
-- How many trips start in Manhattan and end in a different borough?
select count (*) as trips
from trips t 
join zones pu on t.PULocationID=pu.LocationID
join zones du on t.DOLocationID=du.LocationID
where pu.borough ='Manhattan' and du.borough<>'Manhattan';
