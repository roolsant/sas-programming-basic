data parks monuments;
	set pg1.np_summary;
	where type in ("NP", "NM");
	Campers = sum(OtherCamping, TentCampers, RVCamperse, BackcountryCampers);
	keep Reg ParkName DayVisits OtherLodging Campers ParkType;
	format Campers COMMA12.;
	if type = "NP" then do;
		ParkType = "Park";
		output parks;
	end;
	else do;
		ParkType = "Monument";
		output monuments;
	end;
run;
	
	
	