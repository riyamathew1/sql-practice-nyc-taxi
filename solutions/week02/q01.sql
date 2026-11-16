--q01
--Show 20 trips with their pickup Borough and Zone by joining PULocationID to zones.LocationID.

Select t.*, z.Borough, z."Zone"
from trips t left join zones z on t.PULocationID=z.LocationID
limit 20;
