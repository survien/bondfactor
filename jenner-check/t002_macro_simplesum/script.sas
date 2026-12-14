%macro simpleSum(dataset,varlist,outnme);
data &outnme; set _null_;
   format varnme $15. obs best12. mu best12. min best12. max best12. sd best12. skewness best12.
   kurtosis best12. p1 best12. p5 best12. p25 best12. p50 best12. p75 best12.
   p95 best12. p99 best12.;
run;
%let Num=%sysfunc(countw(&varlist));
%do i=1 %to &Num;
%let tmpvar=%scan(&varlist,&i);
proc means data=&dataset noprint;
var &tmpvar;
output out=_summary(drop=_type_ _freq_) n=obs mean=mu min=min max=max std=sd
skew=skewness kurt=kurtosis p1=p1 p5=p5 p25=p25 p50=p50
p75=p75 p95=p95 p99=p99/NOINHERIT;
run;
data _summary;set _summary;
format varnme $15.;
varnme="&tmpvar";
run;
data _summary;retain varnme obs mu min max sd skewness kurtosis p1 p5 p25 p50 p75 p95 p99;
set _summary;run;
proc append base=&outnme data=_summary;run;
%end;
%mend;

/* caller: summary statistics for two mock bond variables */
data bonds;
  do id=1 to 40;
    mretn=round(sin(id)*3+1,0.001);
    amihud=round(mod(id*7,13)/4+id/50,0.001);
    output;
  end;
  drop id;
run;

%simpleSum(bonds,mretn amihud,sumout);

proc print data=sumout noobs;run;
