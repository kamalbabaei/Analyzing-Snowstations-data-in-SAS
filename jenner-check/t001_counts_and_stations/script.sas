data dummyset;
input null;
cards;
;
run;

%macro header;
%let fullname = Kamal BabaeiSonbolabadi;
%let firstname = %scan(&fullname, 1);
%let lastname = %scan(&fullname, 2);
title1 "This Assignment was Completed by &firstname &lastname on &sysday, &sysdate at &systime";
run;
options nonumber nodate;
run;
proc print data = dummyset noobs;
run;
%mend;
%header
proc sql;
create table Lines as
select count(year) as Lines from tmp1.snowstationsdata;
quit;
title2 ' ';
title3 'The Number of Lines Contained in the File';
proc print data = Lines noobs;
   run;
proc contents data = tmp1.snowstationsdata;
run;                                            
proc sql;
create table stats as
select count(distinct STATIONID) as Stations
from tmp1.snowstationsdata;
quit;
title4 "The Number of Different Snow Stations";
proc print data = stats noobs;
