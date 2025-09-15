/* listando as 10 primeiras linhas */
proc print data=pg1.storm_summary (obs=10);
	var Season Name Basin MaxWindMPH MinPressure StartDate EndDate;
run;

/* gerando um sumario de duas colunas */
proc means data=pg1.storm_summary;
	var MaxWindMPH MinPressure;
run;

/* gerando maximos de duas colunas */
proc univariate data=pg1.storm_summary;
	var MaxWindMPH MinPressure;
run;

/* gerando valor unicos e frequencias */
proc freq data=pg1.storm_summary;
	tables Basin Type Season;
run;