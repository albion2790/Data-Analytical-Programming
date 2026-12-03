/*Create a model using a l.r.a */



PROC LOGISTIC DATA = LIB06725.TRAINING_DS OUTMODEL=LIB06725.TRAINING_DS_MODEL;
CLASS
GENDER
FAMILY_MEMBERS
LOAN_LOCATION
LOAN_HISTORY
MARITAL_STATUS
QUALIFICATION
EMPLOYMENT;
/*Above are categorical variables */
MODEL LOAN_APPROVAL_STATUS = /* place here all predictor variables */
/* LOAN_APPLICATION_STATUS is a target variable */
GENDER
FAMILY_MEMBERS
LOAN_LOCATION
LOAN_HISTORY
MARITAL_STATUS
QUALIFICATION
EMPLOYMENT
LOAN_AMOUNT
LOAN_DURATION;
OUTPUT OUT = LIB06725.TRAINING_OUT_DS P = PRED_PROB;
/*PRED_PROB ->Predicted probablity - variable to hold the predicted probability
OUT -> the output will be stored in the dataset
Akaike Information criterion must ( AIC ) < SC (Schwarz Criterion) */
RUN;


