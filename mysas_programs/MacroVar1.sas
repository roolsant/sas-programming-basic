%let parkcode = ZION%;
%let speciescat = Bird;

proc freq data=pg1.np_species;
	where Species_ID like "&parkcode" and Category="&speciescat";
	tables Abundance Conservation_Status;
run;

proc print data=pg1.np_species;
	where Species_ID like "&parkcode" and Category="&speciescat";
	var Species_ID Category Scientific_Name Common_Names;
run;

