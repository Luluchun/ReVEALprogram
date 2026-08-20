/* Adapted from Luluchun/ReVEALprogram kidney_20220126.sas, lines 1689-1705
   (urban vs. rural t-tests on age, education, BMI and waist circumference). */

proc ttest data=survey_person_cut;
class urban;
var age;
run;

proc ttest data=survey_person_cut;
class urban;
var edu;
run;

proc ttest data=survey_person_cut;
class urban;
var bmi_new;
run;

proc ttest data=survey_person_cut;
class urban;
var waist_new;
run;
