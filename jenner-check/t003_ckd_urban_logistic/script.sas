/* Adapted from Luluchun/ReVEALprogram kidney_20220126.sas, lines 1368-1371
   ("Table 3": adjusted odds ratio of CKD by urban/rural residence). */

/*Table 3. The adjusted odds ratio of CKD in relation to risk factors*/
proc logistic data=survey_person_cut desc;
class urban(ref='1');
model ckd=urban;
run;
