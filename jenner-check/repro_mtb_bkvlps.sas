/* Simulated Compustat-style rows (12 firm-years, 4 firms) with the Funda
   variable names used in "Financial Ratio Analytics.sas". */
data funda;
   input gvkey ni pi ebit sale at teq datadate :date9. cusip :$9. naicsh
         epspx prcc_f bkvlps act lct invt cogs dt;
   format datadate date9.;
   datalines;
1001 10 14 20 100 200  80 31DEC2018 111111111 311111 1.0 20 8.0 60 30 10 55 120
1001 12 16 22 110 210  90 31DEC2019 111111111 311111 1.2 24 9.0 62 31 11 60 120
1001 14 18 24 120 220 100 31DEC2020 111111111 311111 1.4 28 10.0 64 32 12 65 120
1002  5  8 12  60 150  50 31DEC2018 222222222 522110 0.5 15 5.0 40 25  5 30 100
1002  6  9 13  65 155  55 31DEC2019 222222222 522110 0.6 18 5.5 41 26  6 33 100
1002  7 10 14  70 160  60 31DEC2020 222222222 522110 0.7 21 6.0 42 27  7 36 100
1003 20 28 40 300 500 200 31DEC2018 333333333 334111 2.0 40 20.0 150 70 40 160 300
1003 22 30 42 310 510 210 31DEC2019 333333333 334111 2.2 44 21.0 152 71 41 165 300
1003 24 32 44 320 520 220 31DEC2020 333333333 334111 2.4 48 22.0 154 72 42 170 300
1004  2  3  5  40 100  30 31DEC2018 444444444 722511 0.2 10 3.0 20 15  4 20  70
1004  3  4  6  45 105  35 31DEC2019 444444444 722511 0.3 12 3.5 21 16  5 22  70
1004  4  5  7  50 110  40 31DEC2020 444444444 722511 0.4 14 4.0 22 17  6 24  70
;
run;

/* Before: the keep= list as written in the RATIO step (no bkvlps). */
data ratio_before;
   set funda(keep=gvkey ni pi ebit sale at teq datadate cusip naicsh epspx prcc_f act lct invt cogs dt);
   MtB = prcc_f/bkvlps;
run;

/* After: the same step with bkvlps added to the keep= list. */
data ratio_after;
   set funda(keep=gvkey ni pi ebit sale at teq datadate cusip naicsh epspx prcc_f bkvlps act lct invt cogs dt);
   MtB = prcc_f/bkvlps;
run;

title 'Before: MtB with bkvlps not in keep=';
proc means data=ratio_before n nmiss median;
   var MtB;
run;

title 'After: MtB with bkvlps in keep=';
proc means data=ratio_after n nmiss median;
   var MtB;
run;
