/* analise de frequencia */
proc freq data=pg1.np_summary;
	tables Reg Type;
run;

/* analise de estatistica */
proc univariate data=pg1.np_summary;
	var Acres;
run;
