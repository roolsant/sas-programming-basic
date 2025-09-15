/* importando um arquivo csv */
proc import datafile='/home/u63830142/EPG1V2/data/storm_damage.csv' dbms=csv 
		out=storm_damage_import replace;
run;

/* criando a tabela de dados */
proc contents data=storm_damage_import;
run;