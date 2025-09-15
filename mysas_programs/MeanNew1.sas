proc means data=pg1.np_westweather nway noprint;
	where Precip > 0;
	class NAME Year;
	var Precip;
	output out=rainstats n=RainDays sum=TotalRain;
run;

title 'Rain Statistics by Year and Park';

proc print data=rainstats noobs label;
	var Name Year RainDays TotalRain;
	label Name='Park Name' RainDays='Number of Days Raining' 
		TotalRain='Total Rain Amount (polegadas)';
run;

title;