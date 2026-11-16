--q05
--Marketing wants airport trips: count trips whose dropoff zone's Zone contains 'Airport'.


with cte as (
select LocationID
from zones
where "Zone" like '%Airport%'
) select count(*)
from cte c join trips t on c.LocationID=t.DOLocationID;
