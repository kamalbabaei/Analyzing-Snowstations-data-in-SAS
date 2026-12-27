proc sql;
create table ayears as
select distinct YEAR, count(distinct STATIONNAME) as Stations
from tmp1.snowstationsdata
group by YEAR;
quit;
title6 "Number Stations With Measurements Sorted by Year";
proc print data = ayears noobs;
run;
proc sql;
create table maxSWE as
select distinct STATIONNAME, max(MaxSWEinches) as Max_SWE
from tmp1.snowstationsdata
group by STATIONNAME;
quit;
title7 "The Highest SWE in Inches per Station";
proc print data = maxSWE noobs;
run;
