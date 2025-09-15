/* importanto o arquivo csv */
proc import datafile='/home/u63830142/EPG1V2/data/storm_damage.tab' dbms=tab 
		out=storm_damage_tab replace;
run;