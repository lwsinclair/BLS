/* Source: NeighborhoodInfoDC/BLS  prog/BLS Formats.sas  (author: Rob Pitingolo)
   The $BLSown and $BLSarea PROC FORMAT definitions map BLS QCEW ownership
   codes and area-type codes to readable labels. These value statements are
   reproduced verbatim from the upstream program; the surrounding demo data and
   PRINT/FMTLIB steps exercise them in isolation (the upstream program builds
   the formats into the BLS format library via %DCData_lib). */

proc format;
  value $BLSown
	'0'	= 'Total Covered'
	'5'	= 'Private'
	'4'	= 'International Government'
	'3'	= 'Local Government'
	'2'	= 'State Government'
	'1'	= 'Federal Government'
	'8'	= 'Total Government'
	'9'	= 'Total UI Covered (Excludes Federal Government)'
	;

  value $BLSarea
    'County' = 'County'
    'MSA' = 'Metro Area'
    'Nation' = 'Nation'
    'State' = 'State'
  ;
run;

/* Demonstrate the formats against representative BLS QCEW code values */
data demo;
  length own_code $1 area_code $10;
  input own_code $ area_code $;
  own_label  = put(own_code,  $BLSown.);
  area_label = put(area_code, $BLSarea.);
datalines;
0 County
5 MSA
4 Nation
3 State
2 County
1 MSA
8 Nation
9 State
;
run;

proc print data=demo noobs label;
  label own_code='Own' own_label='Ownership' area_code='Area Type Code' area_label='Area Type';
run;

/* Show the catalog of formats just created */
proc format fmtlib;
  select $BLSown $BLSarea;
run;
