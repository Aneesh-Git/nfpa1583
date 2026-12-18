/* Step2_Results.sas: Tables 1b and 2b (PROC TABULATE), run on a small simulated stand-in
   for ac.compliance with the same variable names and codings. */
proc format; 
value hp_typef 1='Physician/Medical Doctor/Osteopathic Physician' 2='Nurse practitioner/Physician assistant' 3='Other healthcare professional' 4='Other' 5='Nurse Practitioner and Life Scan' 6='Life Scan';
value hp_servicef 1='HCF (paid contract)' 2='HCP (paid contract)' 3='HCF (volunteer basis)' 4='HCP (volunteer basis)' 5='Others' 6='Life Scan' 7='City Clinic' 8='Medical director in charge of annual screening initiative' 
9='HCF and HCP (both paid contracts)' 10='HCF (volunteer) and HCP (paid contract)'; 
value payf 1='The fire department' 2='The firefigher union' 3='The union and fire department combination' 4='Private health insurance' 5='Others' 6='City' 7='County' 8='Municipality' 9='Fire Department and City';
value concernf 1='Not at all concerned' 2='Slightly concerned' 3='Somewhat concerned' 4='Moderately concerned' 5='Extremely concerned';
value makeupf 1='All career' 2='All volunteer/unpaid' 3='Mixed career and volunteer/unpaid' 4='Paid on call';
value genderf 1='Male' 2='Female' 3='Other' 4='I prefer not to say';
value activestatusf 1='Active firefighter' 2='Retired firefighter' 3='Deferred retirement option plan (DROP) firefigher';
value ff_currentf 1='Career (paid) firefighter' 2='Career (unpaid) volunteer firefighter' 3='Other' 4='Retired';
value assignmentf 1='Chief (in charge of dept)' 2='Deputy Chief' 3='Assistant Chief' 4='Battalion, Division, or District Chief'
5='Lieutenant' 6='Captain' 7='Special Operations Captain' 8='EMS Captain' 9='Administrative' 10='Firefighter' 11='Driver Operator' 12='Firefighter Paramedic' 
13='Firefigher EMT' 14='Health & Safety Officer' 15='Fire Investigator' 16='Fire Trainer/Instructor' 17='Wildland/Wildland Urban Interface' 18='Other' 19='Retired';
value discussriskf 1='Never' 2='Every year' 3='Every 2-3 years' 4='Greater than 3 years';
value regiontypef 1='Rural' 2='Urban' 3='Suburban' 4='Mixed';
value dept_sizef 1='Small' 2='Medium' 3='Large';
value comply_ynf 0='No' 1='Yes';
value medical_v2f 0='Never' 1='Every year or longer'; 
value hptype_v2f 0='Life Scan' 1='Physician/Other Healthcare Professional'; 
value hptype_v3f 0='Life Scan' 1='Other Healthcare Professional' 2='Physician/Medical Doctor'; 
value healthed_binaryf 0='Never' 1='Rarely to Frequently';
value physical_binaryf 0='Never' 1='Between Every 1-4 Years';
value occu_rolef 1='Chief' 2='Lieutenant' 3='Captain' 4='Paramedic/Emergency Medical Technician' 5='Health & Safety Officer' 6='Other'; 
value havehp2f 0='No' 1='Yes'; 
value adhere_levelf 0='Low' 1='Medium' 2='High'; 
run;

data compliance;
	input hfc $ physical_binary fitprog $ healthed_binary fitfile $ compliance_binary age years_served;
	format physical_binary physical_binaryf. healthed_binary healthed_binaryf. compliance_binary comply_ynf.;
	datalines;
No 1 Yes 0 No 1 39 7
No 0 Yes 0 No 1 56 11
Yes 0 Yes 0 Yes 0 29 30
No 0 Yes 1 No 1 28 6
No 1 Yes 1 No 1 42 33
Yes 0 Yes 1 Yes 1 46 25
Yes 0 Yes 0 Yes 0 58 25
No 0 Yes 1 No 1 33 20
Yes 1 Yes 0 Yes 1 34 1
No 1 Yes 0 No 0 60 13
No 1 Yes 1 No 0 41 1
No 0 Yes 0 No 1 34 3
Yes 1 No 0 No 0 46 25
Yes 0 Yes 0 Yes 0 51 24
Yes 1 Yes 1 Yes 1 37 20
Yes 0 Yes 0 No 0 58 6
Yes 0 Yes 0 No 1 43 26
No 1 No 0 Yes 1 36 15
Yes 1 Yes 0 Yes 1 32 18
No 0 Yes 0 Yes 1 46 24
Yes 1 Yes 1 No 0 36 3
No 1 No 0 Yes 0 32 31
No 1 Yes 0 Yes 0 56 35
Yes 0 No 1 Yes 1 58 5
Yes 1 Yes 1 No 1 28 5
Yes 0 No 1 No 0 52 30
No 0 Yes 1 Yes 1 58 2
Yes 1 No 1 Yes 0 51 20
Yes 0 No 1 No 0 43 21
No 0 No 0 Yes 1 52 15
Yes 0 Yes 1 No 1 30 5
Yes 0 No 1 No 1 41 27
No 1 No 1 Yes 1 30 18
No 1 No 0 Yes 0 53 30
Yes 1 Yes 0 Yes 0 35 29
No 0 Yes 0 No 0 44 12
No 0 Yes 0 No 0 50 35
No 0 Yes 1 No 0 36 29
Yes 0 No 1 No 1 48 14
Yes 0 Yes 1 Yes 0 47 35
No 0 No 0 Yes 1 56 22
No 1 Yes 0 Yes 1 55 3
No 0 No 0 No 0 59 6
No 1 Yes 1 No 0 52 14
Yes 1 No 0 No 1 35 33
No 0 Yes 1 Yes 0 59 6
Yes 1 No 1 No 0 43 31
Yes 1 No 1 No 1 34 13
Yes 1 Yes 0 Yes 1 40 10
Yes 1 No 1 Yes 0 59 7
;
run;

title 'Table 1b: Compliance of the NFPA 1583 Health & Fitness Standard - Yes/No Version';
proc tabulate missing data=compliance; 
class hfc physical_binary fitprog healthed_binary fitfile compliance_binary; 
tables all hfc physical_binary fitprog healthed_binary fitfile ,
all*(n colpctn) (compliance_binary)*(n colpctn) / nocellmerge; 
run; 
	

title "Table 2b: Firefighter Sociodemographic and Job Characteristics"; 
	proc tabulate missing data=compliance;
	class compliance_binary; 
	var age years_served; 
	tables age*(mean std min max median q1 q3) years_served*(mean std min max median q1 q3) , all='All' compliance_binary / nocellmerge; 
	run; 


