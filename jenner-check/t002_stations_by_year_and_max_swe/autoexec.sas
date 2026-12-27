options obs=100; /* cap input rows for the captured run */
/* sample rows with the columns the script reads, standing in for the sas7bdat on the author's desktop */
libname tmp1 "%sysfunc(pathname(work))";
data tmp1.snowstationsdata;
  length STATIONID $8 STATIONNAME $30 REGION $20;
  input STATIONID $ STATIONNAME & $30. REGION & $20. YEAR YEARRECORDBEGAN YEARRECORDENDS ELEVATIONINFEET LATITUDE LONGITUDE MaxSWEinches;
  datalines;
S001 ADIN MOUTAIN  Northern  1960 1950 2010 6190 41.2 -120.8 12.5
S001 ADIN MOUTAIN  Northern  1965 1950 2010 6190 41.2 -120.8 15.1
S001 ADIN MOUTAIN  Northern  1970 1950 2010 6190 41.2 -120.8 9.8
S002 BLUE LAKES  Central  1961 1955 2005 8000 38.6 -119.9 40.2
S002 BLUE LAKES  Central  1964 1955 2005 8000 38.6 -119.9 52.7
S002 BLUE LAKES  Central  1972 1955 2005 8000 38.6 -119.9 33.0
S003 CAYUSE FLAT  Central  1963 1948 2012 6700 39.1 -120.5 28.4
S003 CAYUSE FLAT  Central  1970 1948 2012 6700 39.1 -120.5 36.9
S004 MT ROSE  Southern  1966 1952 2008 8900 39.3 -119.9 44.0
S004 MT ROSE  Southern  1971 1952 2008 8900 39.3 -119.9 38.5
;
run;
