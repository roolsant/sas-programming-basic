/* importando o arquivo csv */
proc import datafile='/home/u63830142/EPG1V2/data/np_traffic.csv' dbms=csv 
		out=np_traffic replace;
		guessingrows=n/max;
run;

/* carregando o arquivo */
proc contents data=np_traffic;
run;