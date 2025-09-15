/* padronizando os cabecalhos do arquivo excel */
options validvarname=v7;

/* criando a library com o arquivo */
libname np xlsx '/home/u63830142/EPG1V2/data/np_info.xlsx';

/* carregando a aba do arquivo da library */
proc contents data=np.parks;
run;

/* descarregando a library np */
libname np clear;