libname funccalc '/home/u63830142/EPG1V2/output';

data funccalc.stormcalc;
	set pg1.storm_range;
	WindAvg=mean(wind1, wind2, wind3 , wind4);
	WindRange=range (wind1, wind2, wind3 , wind4);
run;