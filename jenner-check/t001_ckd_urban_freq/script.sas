/* Adapted from Luluchun/ReVEALprogram kidney_20220126.sas, lines 230-238
   ("Table 1": urban/rural comparison of CKD risk-factor prevalence).
   Runs unmodified against the derived survey_person_cut cohort built by
   autoexec.sas. */

/*Table 1*/
/*using MDRD equation for CKD*/
proc freq data=survey_person_cut;
table urban*(age_gp2 gender edu smk betelnut alcohol waist_group bmi_group stage_new DM_prev Gout_prev Lipid_prev Hypertension_prev NoDRmed China_med)/nopercent nocol chisq;
run;
/*Supplement Painkiller Liver_Sup Kidney_Sup Diet_Pill*/
proc freq data=survey_person_cut;
table urban*(NoDRmed2 China_med)/nopercent nocol chisq;
run;
