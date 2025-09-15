libname out '/home/u63830142/EPG1V2/output';

data out.fox;
	set pg1.np_species;
	where Category="Mammal" and Common_Names like"%Fox%" and Common_Names not 
		contains "Squirrel";
	drop Category Record_Status Occurrence Nativeness;
run;

proc sort data=out.fox out=out.fox_sorted;
	by Common_Names;
run;