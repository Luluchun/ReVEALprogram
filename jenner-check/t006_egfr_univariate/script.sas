/* Adapted from Luluchun/ReVEALprogram kidney_20220126.sas, lines 2061-2069
   (distributional summary of eGFR, age and BMI in the full survey_person
   cohort, before the urban/rural split). */

proc univariate data=survey_person;
var eGFR;
run;

proc univariate data=survey_person;
var age_new;
run;

proc univariate data=survey_person;
var bmi_new;
run;
