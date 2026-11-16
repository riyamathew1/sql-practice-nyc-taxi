--q02
--Show each trip's pickup zone AND dropoff zone (join zones twice, on PULocationID and DOLocationID).

select t.*, z."Zone" as pickup_zone, z1."Zone" as dropoff_zone
from trips t left join zones z on t.PULocationID=z.LocationID left join zones z1 on t.DOLocationID=z1.LocationID;
