--q04
-- How many trips start in Manhattan and end in a different borough?
select count (*) as trips
from trips t join zones z on t.PULocationID=z.LocationID
where t.PULocationID=4 and t.DOLocationID<>4;
