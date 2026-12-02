proc svdd data=casuser.engine_training;
  input x1-x24 / level=interval;
  id _all_;
  solver actset;
  kernel rbf / bw=94;
  savestate rstore=casuser.state_s;
 ods output TrainingResults=results ;
run;

proc sql;
 select Value into :Rsqr
	from work.results
	where description='Threshold R Square Value';
quit;


proc astore;
    score data=casuser.test_anomalia out=casuser.all_out rstore=casuser.state_s;
run;
