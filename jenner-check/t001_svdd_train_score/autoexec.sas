options obs=100; /* cap input rows for the captured run */

/* stand-in for the CAS caslib: casuser is an ordinary library here */
libname casuser "%sysfunc(pathname(work))";

/* small sample shaped like ENGINE_TRAINING.csv and the scoring table:
   engine, cycle and 24 interval inputs x1-x24 */
data casuser.engine_training;
  array x[24] x1-x24;
  do engine=1 to 3; do cycle=1 to 20;
    do j=1 to 24; x[j]=rannor(7)+0.1*j; end;
    output;
  end; end;
  drop j;
run;

data casuser.test_anomalia;
  array x[24] x1-x24;
  do engine=100 to 100; do cycle=1 to 30;
    do j=1 to 24; x[j]=rannor(11)+0.1*j+(cycle>25)*3; end;
    output;
  end; end;
  drop j;
run;
