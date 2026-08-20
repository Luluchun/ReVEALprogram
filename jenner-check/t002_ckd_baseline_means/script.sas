/* Adapted from Luluchun/ReVEALprogram kidney_20220126.sas, lines 240-243
   (commented out in the source as an alternative Table 1 summary; enabled
   here to exercise PROC MEANS against the same derived cohort). */

proc means data=survey_person_cut n mean std min max;
class urban;
var age_new bmi_new waist_new Proteinuria Uric_Acid Sugar_AC Cholesterol Triglyceride sbp_new dbp_new;
run;
