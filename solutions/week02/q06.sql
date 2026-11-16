--q06
--Which zones in zones never appear as a pickup location? (Anti-join.)
select distinct z.zone
from zones z left join trips t on z.LocationID=t.PULocationID
where t.PULocationID is null;
