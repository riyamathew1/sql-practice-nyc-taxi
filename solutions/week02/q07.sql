--q07
--For each service_zone, what is the average fare_amount of trips picked up there?
select z.service_zone, avg(t.fare_amount)
from zones z left join trips t on z.LocationID=t.PULocationID
group by z.service_zone
order by z.service_zone;
