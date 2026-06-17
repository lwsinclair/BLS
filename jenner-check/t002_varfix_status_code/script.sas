/* Source: NeighborhoodInfoDC/BLS  prog/Read BLS.sas  (author: Rob Pitingolo)
   The %varfix macro normalizes the BLS QCEW Annual_Average_Status_Code: it
   keeps only the 'N' (not-disclosed) flag and blanks everything else, fixing a
   numeric/character mismatch across the yearly county files. The macro body is
   reproduced verbatim from the upstream program; here it runs over a small mock
   county file shaped like BLSraw.County_<year> (the columns the macro reads),
   so its logic can be exercised without the external L:\Libraries\BLS data. */

/* Mock raw county file standing in for BLSraw.County_2017 */
data County_2017;
  length Area_Code $5 Industry $50 Annual_Average_Status_Code $1;
  input Area_Code $ Industry $ Annual_Average_Weekly_Wage Annual_Average_Status_Code $;
datalines;
11001 Total 1450 N
24031 Total 1320 .
24033 Mining 980
51013 Total 1610 N
51059 Retail 720 .
;
run;

%let start_yr = 2017;
%let end_yr = 2017;

%macro varfix;
%do yr = &start_yr. %to &end_yr.;

data county_&yr._in;
	set County_&yr. (rename = Annual_Average_Status_Code = Annual_Average_Status_Code_in);
	if Annual_Average_Status_Code_in ^= "N" then do;
		Annual_Average_Status_Code = " ";
	end;
	else do;
		Annual_Average_Status_Code = Annual_Average_Status_Code_in;
	end;
	drop Annual_Average_Status_Code_in;

	if Annual_Average_Status_Code = "." then Annual_Average_Status_Code = " ";
run;

%end;
%mend varfix;
%varfix;

proc print data=county_2017_in noobs;
  title "County_2017 after %nrstr(%varfix): disclosure code normalized";
run;

proc freq data=county_2017_in;
  tables Annual_Average_Status_Code / missing;
run;
