
ods graphics on;
ods noproctitle;

title "Categories of Reported Species";
title2 "Everglades";
proc freq data=pg1.np_species order=freq;
where Species_ID like "EVER%" and Category ne "Vascular Plant";
tables Category / nocum plots=freqplot;

run;
title;
