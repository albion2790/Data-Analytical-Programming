/* STEP 3 Find the details of the observations with the missing values in the variable - MARITAL STATUS */ 

TITLE1 'Find the details of the observations with the missing values in the variable - MARITAL STATUS';
FOOTNOTE '----End----';

PROC SQL;

SELECT *
FROM LIB06725.TRAINING_DS t
WHERE ( (t.marital_status IS MISSING) OR
        (t.marital_status EQ '') OR 
        (t.marital_status IS NULL) );

QUIT;


/* STEP 4: Create a temporary dataset to hold marital status and number of applicants */

TITLE1 'Find the mode and impute the missing values found in the variable - MARITAL_STATUS';
FOOTNOTE '-----End-----';

PROC SQL;

CREATE TABLE LIB06725.TRAINING_DS_FI_MARITAL_STATUS AS
SELECT t.marital_status AS MARITAL_STATUS,
       COUNT(*) AS COUNTS
FROM LIB06725.TRAINING_DS t 
WHERE ( (t.marital_status NE '') OR
        (t.marital_status IS NOT NULL ))
GROUP BY t.marital_status;

QUIT;

/* STEP 5: Find the Mode and impute the missing values found in the variable */

PROC SQL;

UPDATE LIB06725.TRAINING_DS
SET marital_status = ( SELECT to.marital_status Label = 'M_STATUS'
                        FROM  LIB06725.TRAINING_DS_FI_MARITAL_STATUS to
                        WHERE to.counts EQ ( SELECT MAX(ti.counts) Label = 'Highest count'
                                              FROM LIB06725.TRAINING_DS_FI_MARITAL_STATUS ti ) )                      
WHERE ( (marital_status IS MISSING) OR
        (marital_status EQ '') OR 
        (marital_status IS NULL) );

QUIT;

