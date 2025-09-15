/* visualizando o arquivo ordenado por AreaName */
proc sort data=pg1.np_largeparks;
	by AreaName;
run;

proc sort data=pg1.np_largeparks out=park_clean dupout=park_dups nodupkey;
	by AreaName;
run;

proc print data=park_dups;
	title "Tabela com as Duplicatas Removidas (park_dups)";
run;