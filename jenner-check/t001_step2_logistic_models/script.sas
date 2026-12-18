/* Step2_Results.sas: formats and regression models, run on a small simulated stand-in
   for the compliance data (same variable names and codings as ac.compliance). */
libname ac '.';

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

data ac.compliance;
	input hfc_count havehp2 medical_v2 hptype_v3 fittool $ dept_size compliance compliance_binary adhere_level;
	hptype_v2 = (hptype_v3 > 0);
	format hptype_v2 hptype_v2f. havehp2 havehp2f. medical_v2 medical_v2f. hptype_v3 hptype_v3f. dept_size dept_sizef.
	compliance_binary comply_ynf. adhere_level adhere_levelf.;
	datalines;
1 0 1 2 Yes 1 2 0 1
3 0 0 0 Yes 2 3 1 1
2 0 0 0 No 1 2 0 1
1 0 1 0 Yes 1 2 0 1
3 0 1 1 Yes 3 5 1 2
1 0 0 1 Yes 3 2 0 1
0 0 0 1 No 2 0 0 0
1 1 0 0 Yes 1 3 1 1
3 1 1 1 No 2 4 1 2
3 1 0 1 Yes 2 4 1 2
2 0 0 2 No 2 1 0 0
3 1 0 0 No 2 2 0 1
0 0 1 2 No 2 0 0 0
1 0 1 1 Yes 3 0 0 0
0 1 0 0 No 1 1 0 0
2 0 0 1 No 3 1 0 0
1 0 1 2 No 3 1 0 0
2 0 0 0 Yes 1 3 1 1
1 0 0 1 Yes 2 1 0 0
3 1 1 0 Yes 2 5 1 2
3 1 1 1 No 1 3 1 1
1 0 0 1 Yes 1 2 0 1
1 0 0 0 Yes 3 2 0 1
0 0 0 2 No 1 1 0 0
1 1 1 1 Yes 1 5 1 2
2 1 1 1 Yes 1 2 0 1
0 1 1 1 Yes 3 5 1 2
3 1 0 2 Yes 3 4 1 2
1 0 1 2 No 1 1 0 0
3 1 0 2 Yes 1 5 1 2
2 0 0 2 No 2 1 0 0
1 1 1 0 No 2 0 0 0
1 1 0 0 Yes 1 2 0 1
2 0 1 2 No 3 3 1 1
0 0 1 2 Yes 2 2 0 1
1 0 1 1 No 3 1 0 0
0 0 0 0 Yes 1 0 0 0
1 1 1 0 Yes 1 3 1 1
0 0 0 1 Yes 1 1 0 0
3 0 1 1 No 1 3 1 1
0 1 1 2 No 3 2 0 1
3 0 1 0 Yes 1 4 1 2
1 0 1 2 Yes 3 4 1 2
3 1 0 2 Yes 1 5 1 2
1 1 0 0 No 3 4 1 2
0 1 1 2 Yes 3 3 1 1
1 1 1 2 Yes 3 1 0 0
1 0 1 0 No 1 1 0 0
2 1 1 0 Yes 2 5 1 2
0 0 1 0 No 1 1 0 0
2 0 0 1 No 1 3 1 1
1 1 1 1 No 1 2 0 1
1 1 0 2 No 1 1 0 0
0 1 1 2 No 3 3 1 1
0 0 0 0 Yes 2 0 0 0
1 1 0 1 No 2 4 1 2
1 1 1 0 No 1 3 1 1
0 1 0 2 Yes 2 1 0 0
0 0 0 1 Yes 2 4 1 2
2 1 0 0 Yes 1 4 1 2
;
run;

/* BINARY LOGISTIC REGRESSION - UVA & MVA */

/* Significant Variables from Univariate Analysis */

	title 'FastC - UVA Logistic Regression Results for Health & Fitness Coordinator Count';
	proc logistic data=ac.compliance; model compliance_binary(event='Yes') = hfc_count; run;
	title 'FastC - UVA Logistic Regression Results for Presence of Healthcare Provider in Fire Department';
	proc logistic data=ac.compliance; class havehp2(ref='No') / param=ref; model compliance_binary(event='Yes') = havehp2; run; 
	title 'FastC - UVA Logistic Regression Results for Medical Exam Frequency';
	proc logistic data=ac.compliance; class medical_v2(ref='Never') / param=ref; model compliance_binary(event='Yes') = medical_v2; run; 
	title 'FastC - UVA Logistic Regression Results for Healthcare Provider Type (2 categories)';
	proc logistic data=ac.compliance; class hptype_v2(ref='Life Scan') / param=ref; model compliance_binary(event='Yes') = hptype_v2; run; 
	title 'FastC - UVA Logistic Regression Results for Healthcare Provider Type (3 categories)';
	proc logistic data=ac.compliance; class hptype_v3(ref='Life Scan') / param=ref; model compliance_binary(event='Yes') = hptype_v3; run;
	title 'FastC - UVA Logistic Regression Results for Presence of Self-Assessment Fitness Tool';
	proc logistic data=ac.compliance; class fittool(ref='No') / param=ref; model compliance_binary(event='Yes') = fittool; run; 
	title 'FastC - UVA Logistic Regression Results for Department Size';
	proc logistic data=ac.compliance; class dept_size(ref='Small') / param=ref; model compliance_binary(event='Yes') = dept_size; run; 

/* Final Multivariate Model (Binary Logistic Regression) */

	title 'FastC - MVA Logistic Regression Results for Significant Variables (from UVA)';
	proc logistic data=ac.compliance; 
	class havehp2(ref='No') medical_v2(ref='Never') hptype_v3(ref='Life Scan') fittool(ref='No') dept_size(ref='Small') / param=ref; 
	model compliance_binary(event='Yes') = hfc_count havehp2 medical_v2 hptype_v3 fittool dept_size / firth maxiter=10000;
	run;

/* MULTINOMIAL LOGISTIC REGRESSION - MVA */

	proc logistic data=ac.compliance desc order=internal; 
	class havehp2(ref='No') medical_v2(ref='Never') hptype_v3(ref='Life Scan') fittool(ref='No') dept_size(ref='Small') / param=ref; 
	model adhere_level = hfc_count havehp2 medical_v2 hptype_v3 fittool dept_size / link=glogit; 
	run; 
	
/* ORDINAL LOGISTIC REGRESSION - UVA & MVA */
	
	title 'FastC - UVA Ordinal Logistic Regression Results for Health & Fitness Coordinator Count';
	proc logistic data=ac.compliance desc; model compliance = hfc_count; run;
	title 'FastC - UVA Ordinal Logistic Regression Results for Presence of Healthcare Provider in Fire Department';
	proc logistic data=ac.compliance desc; class havehp2(ref='No') / param=ref; model compliance = havehp2; run; 
	title 'FastC - UVA Ordinal Logistic Regression Results for Medical Exam Frequency';
	proc logistic data=ac.compliance desc; class medical_v2(ref='Never') / param=ref; model compliance = medical_v2; run; 
	title 'FastC - UVA Ordinal Logistic Regression Results for Healthcare Provider Type (3 categories)';
	proc logistic data=ac.compliance desc; class hptype_v3(ref='Life Scan') / param=ref; model compliance = hptype_v3; run;
	title 'FastC - UVA Ordinal Logistic Regression Results for Presence of Self-Assessment Fitness Tool';
	proc logistic data=ac.compliance desc; class fittool(ref='No') / param=ref; model compliance = fittool; run; 
	title 'FastC - UVA Ordinal Logistic Regression Results for Department Size';
	proc logistic data=ac.compliance desc; class dept_size(ref='Small') / param=ref; model compliance = dept_size; run; 

	title 'FastC - MVA Ordinal Logistic Regression Results for Significant Variables (from UVA)';
	proc logistic data=ac.compliance desc; 
	class havehp2(ref='No') medical_v2(ref='Never') hptype_v3(ref='Life Scan') fittool(ref='No') dept_size(ref='Small') / param=ref; 
	model compliance= hfc_count havehp2 medical_v2 hptype_v3 fittool dept_size / link=cumlogit; 
	run;	
	
/* LINEAR REGRESSION VIA PROC GLM */

	title 'FastC - Linear Regression Results for Significant Variables (from UVA)';
	proc glm data=ac.compliance order=data;
	class havehp2 medical_v2 hptype_v3 fittool dept_size;
	model compliance = hfc_count havehp2 medical_v2 hptype_v3 fittool dept_size / solution;
	run;
	

