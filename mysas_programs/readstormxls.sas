/* padronizando os cabecalhos */
options validvarname=v7;

/* criando uma library */
libname xlstorm xlsx '/home/u63830142/EPG1V2/data/storm.xlsx';

/* gerando um relatorio */
proc contents data=xlstorm.storm_summary;
run;

/* descarregando a libray */
libname xlstorm clear;