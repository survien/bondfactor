%macro catnme(prefix,num1,num2,start);
%global portname;
%let portname=&prefix.1&start;

%do k=2 %to &num1;
	%let portname=%sysfunc(catx(%str( ),%str(&portname),%str(&prefix.&k.&start)));
%end;
%mend catnme;


%macro getvars(dsn);
    %global vlist;
    proc sql;
        select name into :vlist separated by ' '
        from dictionary.columns
        where memname = upcase("&dsn");
    quit;
%mend;


/* caller: build the port-name list for a 3x3 grid, and list the columns of a mock dataset */
%catnme(port,3,3,2);
%put PORTNAME=&portname;

data bonds;
  input secid trdmon rating1 mretn;
  datalines;
1 201001 1 0.5
2 201001 2 -0.2
3 201001 3 1.1
;
run;

%getvars(bonds);
%put VLIST=&vlist;
