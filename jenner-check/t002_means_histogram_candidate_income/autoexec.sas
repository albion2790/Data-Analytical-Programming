options obs=100; /* cap input rows for the captured run */

/* Stand-in for the author permanent library LIB06725: 60 synthetic loan applications */

data LIB06725.TRAINING_DS;
  length sme_loan_id_no $8 gender $6 family_members $2 loan_location $9
         marital_status $3 qualification $12 employment $4;
  do i = 1 to 60;
    sme_loan_id_no = cats('LP', put(1000 + i, 4.));
    gender = scan('Male Female Male Male Female', mod(i, 5) + 1);
    if mod(i, 13) = 0 then gender = '';
    family_members = scan('0 1 2 3+', mod(i, 4) + 1);
    if mod(i, 11) = 0 then family_members = '';
    loan_location = scan('Urban Semiurban Rural', mod(i, 3) + 1);
    marital_status = scan('Yes No Yes Yes', mod(i, 4) + 1);
    if mod(i, 17) = 0 then marital_status = '';
    qualification = scan('Graduate NotGraduate Graduate', mod(i, 3) + 1);
    employment = scan('No Yes No No', mod(i, 4) + 1);
    if mod(i, 19) = 0 then employment = '';
    candidate_income = 2500 + mod(i * 379, 6000);
    guarantee_income = mod(i * 211, 3000);
    loan_amount = 80 + mod(i * 37, 200);
    if mod(i, 14) = 0 then loan_amount = .;
    loan_duration = 120 + 60 * mod(i, 5);
    if mod(i, 23) = 0 then loan_duration = .;
    loan_history = (mod(i, 6) ne 0);
    loan_approval_status = scan('Y N Y Y N Y N Y Y Y', mod(i * i + 3 * i, 10) + 1);
    output;
  end;
  drop i;
run;

data LIB06725.TESTING_DS;
  set LIB06725.TRAINING_DS(obs=25 drop=loan_approval_status);
run;
