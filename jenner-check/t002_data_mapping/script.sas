/* Excerpt of contest_loader.sas: the SOA sales-data parse. The zip download is replaced by
   inline rows copied from soa_data/Data Visualization - Mockup Sales Data.csv. */
libname soa_data "." ;

/* Parse boolean values in CSV files */
proc format;
	invalue booln(upcase just)
		'TRUE'=1
		'FALSE'=0
		other=.
	;
	value boolc
		1='TRUE'
		0='FALSE'
	;
	invalue $purchasefix(just)
		'$-'='$0'
		other=_same_
	;
run;

/* Read data from downloaded zipped CSV files into SAS datasets */
data soa_data.sales_data;
	attrib
		id
			label="ID"
		age
			label="Age"
		gender
			label="Gender"
			length=$1
		smoker
			label="Smoker"
			length=$2
		loc
			label="Location"
			length=$20
		quoted_ben
			label="Quoted Benefit"
			informat=dollar10.
			format=dollar10.
		quoted_term
			label="Quoted Term"
		quoted_prem
			label="Quoted Premium"
			informat=dollar7.2
			format=dollar7.2
		quote_dt
			label="Date of Quote"
			informat=mmddyy10.
			format=date9.
		app_received_dt
			label="Date Application Received"
			informat=mmddyy10.
			format=date9.
		height
			label="Height (inches)"
		weight
			label="Weight (lbs)"
		bmi
			label="BMI"
			informat=4.2
		accel_dec
			label="Accelerated Decision"
			informat=booln.
			format=boolc.
		uw_dec
			label="UW Decision"
			length=$20
		uw
			label="Underwriter"
			length=$30
		pct_loading
			label="Percent Loading"
			format=percent8.
		per_mille_loading
			label="Per Mille Loading"
			format=dollar9.
		uw_dec_dt
			label="Date of UW Decision"
			format=date9.
			informat=mmddyy10.
		purchase_dt
			label="Date of Purchase"
			format=date9.
			informat=mmddyy10.
		_purchase_ben
			length=$20
			informat=$purchasefix.
		_purchase_prem
			length=$20
			informat=$purchasefix.
		purchase_ben
			label="Purchase Benefit"
			informat=dollar10.
			format=dollar10.
		purchase_prem
			label="Purchase Premium"
			informat=dollar7.2
			format=dollar7.2
		campaign
			label="Campaign"
			length=$30
		;
	infile
		datalines
		firstobs=2
		dsd
		dlm=','
	;
	input
		id
		age
		gender $
		smoker $
		loc $
		quoted_ben
		quoted_term
		quoted_prem
		quote_dt
		app_received_dt
		height
		weight
		bmi
		accel_dec 
		uw_dec $
		uw $
		_pct_loading
		per_mille_loading
		uw_dec_dt
		purchase_dt
		_purchase_ben $
		_purchase_prem $
		campaign $
	;
	
	if _pct_loading ne . then pct_loading = _pct_loading/100;
		else pct_loading = .;
	if ~missing(_purchase_prem) then purchase_prem = input(_purchase_prem, dollar7.2);
		else purchase_prem = .;
	if ~missing(_purchase_ben) then purchase_ben = input(_purchase_ben, dollar10.);
	drop _pct_loading _purchase_prem _purchase_ben;
datalines;
id,Age,Gender,Smoker,Location, Quoted Benefit ,Quoted Term, Quoted Premium ,Date of Quote,Date Application Received,Height (inches),Weight (lbs),BMI, Accelerated Decision ,UW Decision,Underwriter,Percent Loading,Per mille Loading,Date of UW Decision,Date of Purchase, Purchase Benefit , Purchase Premium ,Campaign
1,38,F,NS,South," $100,000 ",10, $10.80 ,3/1/2020,3/1/2020,64,136,23.3,TRUE,Standard,,0,0,3/1/2020,3/1/2020," $100,000 ", $10.80 ,Paper Jam
2,25,F,NS,South," $500,000 ",10, $14.40 ,3/1/2020,3/1/2020,65,151,25.1,FALSE,Standard,Chester Minit,0,0,3/3/2020,4/3/2020," $500,000 ", $14.40 ,Comission Impossible
3,36,M,S,South," $250,000 ",10, $30.38 ,3/1/2020,3/2/2020,71,209,29.1,FALSE,Rated,Jack Pott,50,0,3/20/2020,, $-   , $-   ,Paper Jam
4,25,F,NS,South," $500,000 ",10, $14.40 ,3/1/2020,3/5/2020,62,142,26,FALSE,Standard,Kay Oss,0,0,3/8/2020,3/12/2020," $500,000 ", $14.40 ,Comission Impossible
5,30,F,NS,South," $250,000 ",10, $11.25 ,3/1/2020,,0,0,0,,,,0,0,,, $-   , $-   ,Creepy Callers
6,47,F,NS,South," $500,000 ",10, $36.90 ,3/1/2020,3/6/2020,66,157,25.3,FALSE,Standard,Crystal Ball,0,0,3/7/2020,, $-   , $-   ,Comission Impossible
7,32,M,NS,West," $500,000 ",10, $23.85 ,3/1/2020,3/2/2020,70,277,39.7,FALSE,Rated,Crystal Ball,100,0,3/4/2020,3/7/2020," $500,000 ", $42.30 ,Paper Jam
8,28,M,NS,Northeast," $1,000,000 ",10, $42.30 ,3/1/2020,3/4/2020,66,128,20.7,FALSE,Standard,Crystal Ball,0,0,3/6/2020,, $-   , $-   ,Paper Jam
9,40,F,NS,Midwest," $450,000 ",10, $22.82 ,3/1/2020,3/5/2020,61,141,26.6,FALSE,Rated,Crystal Ball,25,0,3/6/2020,3/7/2020," $250,000 ", $17.49 ,Creepy Callers
12,30,M,NS,West," $500,000 ",10, $23.85 ,3/1/2020,3/5/2020,64,368,63.2,FALSE,Withdrawn,Crystal Ball,0,0,,, $-   , $-   ,Creepy Callers
19,38,M,NS,South," $100,000 ",10, $11.43 ,3/1/2020,3/1/2020,70,173,24.8,FALSE,Withdrawn,Arty Fischel,0,0,,, $-   , $-   ,Paper Jam
44,34,F,NS,South," $100,000 ",10, $9.99 ,3/1/2020,3/1/2020,66,154,24.9,FALSE,Declined,Shirley U.Care,0,0,3/6/2020,, $-   , $-   ,Paper Jam
81,45,M,NS,West," $500,000 ",10, $46.35 ,3/2/2020,3/7/2020,68,160,24.3,FALSE,Declined,Shirley U.Care,0,0,3/14/2020,, $-   , $-   ,Comission Impossible
101,32,M,NS,South," $250,000 ",10, $15.30 ,3/2/2020,3/4/2020,65,146,24.3,FALSE,Declined,Shirley U.Care,0,0,3/7/2020,, $-   , $-   ,Paper Jam
;
run;

/* Manipulate the data */
data sales_data_mapped;
	set soa_data.sales_data;
	attrib
		not_taken
			length=3
			label='UW quote not purchased'
			format=boolc.
		dtq_or_withdrawn
			length=3
			label='UW declined to quote'
			format=boolc.
		no_app_submitted
			length=3
			label='Application not submitted'
			format=boolc.
		speed_to_app
			label='Days between Quote and App Received Dates'
			format=best3.
		speed_to_uw_dec
			label='Days between Quote and UW Decision Dates'
			format=best3.
		speed_to_purchase
			label='Days between Quote and Purchase Dates'
			format=best3.
		purchase_quoted_ben_diff
			label='Difference between App. and Purchase Ben. Amt.'
			format=dollar10.
		purchase_quoted_prem_diff
			label='Difference between App. and Purchase Prem.'
			format=dollar7.2
	;
	if ~missing(quote_dt) and missing(app_received_dt) then no_app_submitted=1;
	else do;
		no_app_submitted=0;
		speed_to_app = app_received_dt - quote_dt;
	end;
	if ~no_app_submitted and (upcase(uw_dec)='DECLINED' or upcase(uw_dec)='WITHDRAWN') then dtq_or_withdrawn=1;
	else do;
		dtq_or_withdrawn=0;
		speed_to_uw_dec = uw_dec_dt - quote_dt;
	end;
	if ~dtq_or_withdrawn and missing(purchase_dt) then not_taken=1;
	else do;
		not_taken=0;
		speed_to_purchase = purchase_dt - quote_dt;
	end;
	if upcase(uw_dec)='RATED' and ~not_taken then do;
			purchase_quoted_ben_diff = purchase_ben - quoted_ben;
			purchase_quoted_prem_diff = purchase_prem - quoted_prem;
	end;
	else do;
			purchase_quoted_ben_diff=0;
			purchase_quoted_prem_diff=0;
	end;
run;

proc print data=sales_data_mapped;
run;
