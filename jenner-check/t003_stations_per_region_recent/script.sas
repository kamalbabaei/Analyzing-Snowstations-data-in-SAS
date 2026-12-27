proc sql;
create table rstations as
select distinct REGION, count(distinct STATIONNAME) as Stations_Per_Region
from tmp1.snowstationsdata
group by REGION;
quit;
title9 "Number of Stations per Region";
proc print data = rstations noobs;
run;
proc sql;
create table recent as
select STATIONID as STATION_ID, STATIONNAME as STATION_NAME, REGION, ELEVATIONINFEET as ELEVATION,
LATITUDE, LONGITUDE, max(MaxSWEinches) as TOTAL_MAX_SWE
from tmp1.snowstationsdata
where YEAR > 1962
group by YEAR;
quit;
title10 "Station Data for the Past 50 Years";
proc print data = recent noobs;
run;
