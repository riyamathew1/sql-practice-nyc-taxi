--q08
--Find trips whose PULocationID has no match in zones, or maps to Borough 'Unknown'/'N/A'. How many are there?
select count(*)
from trips t left join zones z on t.PULocationID=z.LocationID
where z.LocationID is null or z.borough in ('Unknown','N/A');
--where z.LocationID is null or z.borough in ('Unknown','N/A');
