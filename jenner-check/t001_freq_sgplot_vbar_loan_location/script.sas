TITLE 'Figure Number 3 - Univiarate Analysis of the Categorical Variale: LOAN_LOACTION';

PROC FREQ DATA = LIB06725.TRAINING_DS;

TABLE LOAN_LOCATION ;

RUN;

ODS GRAPHICS / RESET WIDTH = 4.0 IN HEIGHT = 3.0 IN IMAGEMAP;

PROC SGPLOT DATA = LIB06725.TRAINING_DS;

VBAR LOAN_LOCATION ;

TITLE 'Figure Number 3 - Univariate Analaysis of the categorical variable LOAN_LOCATION';

RUN;
