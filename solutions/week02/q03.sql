--q03
-- Which 10 pickup zones have the most trips?
select zone, count (*) as trips
from trips t join zones z on t.PULocationID=z.LocationID
group by zone
order by count(*) desc
limit 10;
