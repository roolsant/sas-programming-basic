ods graphics on;
ods noproctitle;

title 'Selected Park Types by Region';

proc freq data=pg1.np_codelookup order=freq;
	where Type in ('National Historic Site', 
		           'National Monument', 
		           'National Park');
	tables Type*Region / nocol crosslist 
		   plots=freqplot(groupby=row scale=rowpercent orient=horizontal);
run;

title;