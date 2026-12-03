options obs=100; /* cap input rows for the captured run */

/* Stand-in for the author permanent library LIB06725: 100 synthetic loan applications */

data LIB06725.TRAINING_DS;
  length sme_loan_id_no $8 gender $6 family_members $2 loan_location $9
         marital_status $3 qualification $12 employment $4;
  seed = 12345;
  do i = 1 to 100;
    sme_loan_id_no = cats('LP', put(1000 + i, 4.));
    seed = mod(seed * 16807, 2147483647); u1 = seed / 2147483647;
    seed = mod(seed * 16807, 2147483647); u2 = seed / 2147483647;
    seed = mod(seed * 16807, 2147483647); u3 = seed / 2147483647;
    seed = mod(seed * 16807, 2147483647); u4 = seed / 2147483647;
    seed = mod(seed * 16807, 2147483647); u5 = seed / 2147483647;
    seed = mod(seed * 16807, 2147483647); u6 = seed / 2147483647;
    seed = mod(seed * 16807, 2147483647); u7 = seed / 2147483647;
    seed = mod(seed * 16807, 2147483647); u8 = seed / 2147483647;
    seed = mod(seed * 16807, 2147483647); u9 = seed / 2147483647;
    seed = mod(seed * 16807, 2147483647); u10 = seed / 2147483647;
    gender = ifc(u1 < 0.55, 'Male', 'Female');
    family_members = scan('0 1 2 3+', 1 + floor(u2 * 4));
    loan_location = scan('Urban Semiurban Rural', 1 + floor(u3 * 3));
    marital_status = ifc(u4 < 0.6, 'Yes', 'No');
    qualification = ifc(u5 < 0.7, 'Graduate', 'NotGraduate');
    employment = ifc(u6 < 0.25, 'Yes', 'No');
    candidate_income = round(2500 + u7 * 6000);
    guarantee_income = round(u8 * 3000);
    loan_amount = round(80 + u9 * 200);
    loan_duration = 120 + 60 * floor(u2 * 5);
    loan_history = (u3 < 0.8);
    if 0.5 * loan_history + 0.2 * (qualification = 'Graduate') + 1.2 * u10 > 0.9
      then loan_approval_status = 'Y'; else loan_approval_status = 'N';
    output;
  end;
  drop i seed u1-u10;
run;

data LIB06725.TESTING_DS;
  set LIB06725.TRAINING_DS(drop=loan_approval_status);
run;
