/* Adapted from Luluchun/ReVEALprogram kidney_20220126.sas, lines 1679-1681
   (correlation among age, gender and prevalent risk factors). */

proc corr data=survey_person_cut;
var age gender DM_prev Hypertension_prev Gout_prev smk alcohol betelnut;
run;
