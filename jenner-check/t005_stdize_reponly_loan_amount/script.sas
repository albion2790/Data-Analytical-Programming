/* STEP 3: List the details of the observations with missing values in the continuous variable */ 
TITLE1 'List the details of the observations with missing values in the variable - LOAN_AMOUNT';
FOOTNOTE '----End----';

PROC SQL;

SELECT *
FROM LIB06725.TRAINING_DS t
WHERE ( ( t.loan_amount EQ . ) OR
		( t.loan_amount IS NULL ) );
		  
QUIT;

/* STEP 4: Impute the missing values found in the continuous variable - LOAN_AMOUNT  */

TITLE1 'Impute the missing values found in the continuous variable - LOAN_AMOUNT';
FOOTNOTE '-----End-----';

PROC STDIZE DATA=LIB06725.TRAINING_DS REPONLY

METHOD=MEAN OUT=LIB06725.TRAINING_DS;
VAR loan_amount;

QUIT;
QUIT;
