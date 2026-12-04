/* mock sample standing in for SeatBelts.xls (replaces proc import + libname) */
data Seatbelt;
	input state $ year vmt fatalityrate sb_useage speed70 drinkage21 income age ba08 primary;
	datalines;
CA 1988 189781 0.04328 0.497 0 0 22186 38.2127 0 1
CA 1989 50408 0.04202 0.407 0 0 28104 34.1817 0 0
CA 1990 242570 0.01395 0.583 0 1 31332 36.2743 0 1
CA 1991 45999 0.04422 0.323 0 1 25744 34.1914 0 1
CA 1992 114752 0.01540 0.586 0 1 27101 30.9743 0 0
CA 1993 127981 0.02838 0.566 1 1 28628 35.8556 1 1
CA 1994 177164 0.02020 0.390 0 1 22341 35.7442 1 1
CA 1995 255318 0.02150 0.790 0 1 29387 34.1812 1 0
CO 1988 276357 0.02592 0.781 0 0 30143 35.7303 1 1
CO 1989 203594 0.03161 0.590 1 0 22126 38.3997 1 1
CO 1990 54078 0.01400 0.651 1 1 25662 37.1663 1 0
CO 1991 262061 0.02373 0.605 1 1 21965 32.1821 1 0
CO 1992 149821 0.02513 0.758 1 1 22320 31.6637 1 1
CO 1993 91788 0.03904 0.732 1 1 32573 34.1530 1 1
CO 1994 140980 0.01698 0.388 0 1 31789 32.3334 1 0
CO 1995 157754 0.02130 0.373 1 1 30991 35.6634 0 0
CT 1988 259412 0.04168 0.690 1 0 27521 33.9898 0 1
CT 1989 229947 0.01405 0.334 0 0 28219 31.6230 1 0
CT 1990 73676 0.01201 0.376 0 1 26957 36.1374 0 0
CT 1991 217252 0.01690 0.426 1 1 30867 33.6416 0 0
CT 1992 275888 0.04477 0.533 1 1 26109 30.8588 0 1
CT 1993 158808 0.02779 0.646 0 1 24362 39.5099 1 0
CT 1994 34178 0.03702 0.449 0 1 32406 38.4545 1 0
CT 1995 206487 0.03747 0.566 1 1 31427 32.2304 0 0
AL 1988 230074 0.03642 0.413 1 0 26825 37.3100 0 1
AL 1989 267589 0.02055 0.646 1 0 28327 38.0857 1 1
AL 1990 62225 0.01928 0.413 0 1 26533 32.0437 0 1
AL 1991 200358 0.03839 0.342 0 1 27365 37.8230 0 1
AL 1992 113596 0.02632 0.618 0 1 32826 33.9584 1 0
AL 1993 103286 0.01761 0.364 0 1 30679 39.0485 0 1
AL 1994 203714 0.01715 0.574 0 1 21233 37.9936 0 0
AL 1995 247441 0.04456 0.397 0 1 21458 32.5183 1 0
AZ 1988 190912 0.02056 0.510 0 0 21997 39.1002 1 1
AZ 1989 290931 0.02588 0.759 0 0 29713 31.5184 0 1
AZ 1990 116001 0.03208 0.688 0 1 23823 31.4156 0 0
AZ 1991 190908 0.03452 0.565 1 1 22738 38.8323 0 0
AZ 1992 120299 0.02114 0.686 1 1 30203 30.2787 0 1
AZ 1993 190715 0.03221 0.553 0 1 32349 32.7719 1 0
AZ 1994 294312 0.04093 0.771 1 1 30167 38.9275 0 1
AZ 1995 91897 0.02575 0.496 1 1 22188 36.7116 1 0
NY 1988 131510 0.03409 0.692 0 0 32732 36.4346 1 0
NY 1989 152701 0.04113 0.784 0 0 22542 33.9826 1 0
NY 1990 137289 0.01733 0.516 1 1 26556 34.2128 1 1
NY 1991 68336 0.03583 0.310 1 1 28216 37.0315 1 1
NY 1992 291284 0.03259 0.556 0 1 22848 39.8508 0 0
NY 1993 64072 0.02076 0.320 0 1 25430 37.5578 1 1
NY 1994 232833 0.01693 0.760 1 1 32475 33.2705 1 0
NY 1995 116125 0.02604 0.336 0 1 31394 30.8857 1 0
;
run;

data Seatbelt0;
	set Seatbelt;
proc format;
	Value Speedlimit	1=">=70"
						0="<70";
						
	Value Ageover		1=">=21"
						0="<21";
	
	Value BloodLevel	1="<=0.08%"
						0=">0.08%";
						
	Value Enforcement	1="Primary"
						0="Not Primary";
run;
proc print data=Seatbelt0;
format speed70 Speedlimit. drinkage21 Ageover. ba08 BloodLevel. 
primary Enforcement.;
run;
/* The values of categorical variables were changed to match their
description using proc format and reformatted with the format statement.*/

data Seatbelt1;
	set Seatbelt0;
	label state="State"
		  year="Year"
		  vmt="Traffic Miles/Year"
		  fatalityrate="Fatality Rate"
		  sb_useage="Seat Belt Use"
		  speed70="Speed"
		  drinkage21="Drink Age"
		  income="Income"
		  age="Age"
		  ba08="Blood Alcohol Level"
		  primary="Enforcement";
		  format vmt comma7.;
		  format income dollar8.; 
run;
proc print data=Seatbelt1 label;
format speed70 Speedlimit. drinkage21 Ageover. ba08 BloodLevel. 
primary Enforcement.;
run;
/* Label statement was used to rename column names. Values were adjusted
so that they would have a dollar sign or commas using the format statment.*/

data Seatbelt2;
	set Seatbelt1;
age=round(age,0.1);
fatalityrate=round(fatalityrate,0.001);
run;
proc print data=Seatbelt2 label ;
format speed70 Speedlimit. drinkage21 Ageover. ba08 BloodLevel. 
primary Enforcement.;
run;
/* Values that had to many decimal points were rounded using the
round(variable,how many places).*/

proc sql;
 	CREATE TABLE Highest_fatality as
 	SELECT state,
 		   year,
 		   fatalityrate
 	FROM Seatbelt2
 	GROUP BY state
 	HAVING fatalityrate=max(fatalityrate);
 quit;
/* proc sql was used to filter the dataset to get the highest fatality rate
in each state regardless of year. create table= creates a table that can be used
in data step. select= chooses variables to use. from= gets data from.
group by= step is associated with having step. orders ascending data by 
that variable. Having= finds specific data.*/

proc sort data=Highest_fatality out=Seatbelt3 NODUPKEY;
by state;
run;
/* proc sort was used to eliminate duplicate states with same fatality 
rate from the proc sql table created.*/

proc print data=Seatbelt3 label noobs;
var State Year fatalityrate;
run;

proc sql;
 	CREATE TABLE Seatbelt4 as
 	SELECT *
 	FROM Seatbelt
 	WHERE year >=1990 and SUBSTR(state,1,1)="C";
quit;
 
proc print data=Seatbelt4 noobs;
var state year sb_useage;
run;
/* proc sql was used to select all the data within the parameters 
of the where statement.*/

proc transpose data=Seatbelt4
               out=seatbelt5
               (drop=_label_);
   by state;
   id year;
   var sb_useage;
run;
proc print data=seatbelt5 noobs;
run;
/* proc transpose allowed for the var (sb_useage) to be converted from a
column to a row and changed the column headings to years using the id
statement. by statement included the state variable but it wasnt transposed.*/

proc means maxdec=1 data=Seatbelt2 N Mean STDDEV Max Min NMISS;
var vmt;
run;
proc means data=Seatbelt0 N Mean STDDEV Max Min NMISS;
var fatalityrate;
run;
proc means maxdec=1 data=Seatbelt2 N Mean STDDEV Max Min NMISS;
var sb_useage;
run;
proc means maxdec=1 data=Seatbelt2 N Mean STDDEV Max Min NMISS;
var income;
run;
proc means maxdec=1 data=Seatbelt2 N Mean STDDEV Max Min NMISS;
var age;
run;
/* proc means was used to get statistical information for each numeric
variable.*/

proc means maxdec=1 data=Seatbelt2 N Mean Max Min NMISS ;
var vmt fatalityrate sb_useage income age;
class state;
format speed70 Speedlimit. drinkage21 Ageover. ba08 BloodLevel. 
primary Enforcement.;
run;
proc means maxdec=1 data=Seatbelt2 N Mean Max Min NMISS ;
var vmt fatalityrate sb_useage income age;
class speed70;
format speed70 Speedlimit. drinkage21 Ageover. ba08 BloodLevel. 
primary Enforcement.;
run;
proc means maxdec=1 data=Seatbelt2 N Mean Max Min NMISS ;
var vmt fatalityrate sb_useage income age;
class drinkage21;
format speed70 Speedlimit. drinkage21 Ageover. ba08 BloodLevel. 
primary Enforcement.;
run;
proc means maxdec=1 data=Seatbelt2 N Mean Max Min NMISS ;
var vmt fatalityrate sb_useage income age;
class ba08;
format speed70 Speedlimit. drinkage21 Ageover. ba08 BloodLevel. 
primary Enforcement.;
run;
proc means maxdec=1 data=Seatbelt2 N Mean Max Min NMISS ;
var vmt fatalityrate sb_useage income age;
class primary;
format speed70 Speedlimit. drinkage21 Ageover. ba08 BloodLevel. 
primary Enforcement.;
run;
/* proc means was used to get statistics of each numeric variables by 
each categorical variables.*/
 
proc univariate data=Seatbelt2 noprint;
histogram vmt;
histogram vmt/kernel;
run;
proc univariate data=Seatbelt2 noprint;
histogram fatalityrate;
histogram fatalityrate/kernel;
run;
proc univariate data=Seatbelt2 noprint;
histogram sb_useage;
histogram sb_useage/kernel;
run;
proc univariate data=Seatbelt2 noprint;
histogram income;
histogram income/kernel;
run;
proc univariate data=Seatbelt2 noprint;
histogram age;
histogram age/kernel;
run;
/* proc univariate step was used to create histograms and density plots
for numeric variables.*/

proc print data=Seatbelt2 label;
var year vmt fatalityrate sb_useage speed70 drinkage21 income age ba08 primary;
ID state;
where sb_useage>0.5 and age>35 and income>28000;
format speed70 Speedlimit. drinkage21 Ageover. ba08 BloodLevel. 
primary Enforcement.;
run;
/* This creates a partial output of a dataset*/
