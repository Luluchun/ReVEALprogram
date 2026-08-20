/* options obs=100; caps input rows for the captured run */
options obs=100;

/* Shared prelude adapted from Luluchun/ReVEALprogram kidney_20220126.sas lines 1-226.
   Substitution: the original PROC IMPORT DATAFILE= pointed at a hardcoded
   local path (D:\Dropbox\...\survey.csv). This bundle runner never uploads
   sibling data files (see jenner-check/README.md), so the same column shape
   is supplied inline via DATALINES instead of PROC IMPORT. All derivation
   logic below is verbatim from the source script. */

data data;
infile datalines dsd dlm=' ' missover;
input ID :$8. No_ :$8. Date :$16. Birth :$16. height weight waist sbp dbp hr
      eGFR Proteinuria gender Creatinine_Blood Sugar_AC Uric_Acid Cholesterol
      Triglyceride Med_NY None Painkiller Liver_Sup Kidney_Sup Diet_Pill
      Smoke_Hist Drink_Hist Eat_Hist P_DM P_hyperuricemia P_hyperlipidemia
      P_hypertension Educ_level Career P_Kidneydisease;
datalines;
S1001 1-01 VS0120200110 BD0119650305 165 68 82 128 80 72 72 110 1 0.8 98 5.5 180 120 10 1 10 10 10 10 10 10 10 0 0 0 0 30 10 0
S1002 1-02 VS0120200110 BD0119580712 158 55 75 132 84 68 58 180 0 0.9 102 6.1 210 150 10 1 10 10 10 10 1 10 10 1 0 1 1 40 20 0
S1003 2-03 VS0220200111 BD0219701122 172 80 95 140 90 80 45 220 1 1.1 140 7.8 240 190 20 0 10 1 10 10 1 1 10 0 1 0 1 20 50 1
S1004 2-04 VS0220200111 BD0219801203 160 60 70 118 76 66 88 95 0 0.7 90 4.8 170 100 10 1 10 10 10 10 10 10 10 0 0 0 0 50 10 0
S1005 3-05 VS0320200112 BD0319551015 168 74 90 150 92 74 38 260 1 1.3 160 8.5 260 210 20 0 1 1 1 10 1 1 1 1 1 1 1 10 50 1
S1006 3-06 VS0320200112 BD0319750620 155 50 68 110 70 60 95 80 0 0.6 85 4.2 160 90 10 1 10 10 10 10 10 10 10 0 0 0 0 40 10 0
S1007 4-07 VS0420200113 BD0419620418 175 85 98 145 88 78 52 190 1 1.0 130 7.2 230 175 20 0 10 10 1 10 1 10 1 1 0 1 1 30 50 1
S1008 4-08 VS0420200113 BD0419900525 163 58 72 116 74 64 92 70 0 0.65 88 4.5 165 95 10 1 10 10 10 10 10 10 10 0 0 0 0 50 10 0
S1009 5-09 VS0520200114 BD0519680908 170 90 105 155 95 82 30 310 1 1.5 175 9.1 270 230 20 0 1 1 1 1 1 1 1 1 1 1 1 10 50 1
S1010 5-10 VS0520200114 BD0519831210 159 62 74 120 78 70 85 100 0 0.75 95 5.0 175 110 10 1 10 10 10 10 10 10 10 0 0 0 0 40 10 0
S1011 6-11 VS0620200115 BD0619771102 166 70 84 135 86 76 60 150 1 0.95 120 6.8 220 160 10 1 10 10 10 10 1 1 10 0 0 0 1 30 20 0
S1012 6-12 VS0620200115 BD0619640226 161 65 79 125 80 68 78 120 0 0.85 105 5.8 190 130 10 1 10 10 10 10 10 10 1 0 0 0 0 20 10 0
S1013 7-13 VS0720200116 BD0719540814 178 92 110 160 98 84 25 340 1 1.6 180 9.8 280 250 20 0 1 1 1 1 1 1 1 1 1 1 1 10 50 1
S1014 7-14 VS0720200116 BD0719881130 157 54 69 112 72 62 96 65 0 0.6 82 4.0 155 85 10 1 10 10 10 10 10 10 10 0 0 0 0 50 10 0
S1015 8-15 VS0820200117 BD0819720307 169 78 92 138 87 77 48 200 1 1.05 135 7.5 235 180 20 0 10 1 10 10 1 10 1 1 1 0 1 30 50 1
S1016 8-16 VS0820200117 BD0819940419 164 60 71 114 73 65 90 75 0 0.7 90 4.6 168 98 10 1 10 10 10 10 10 10 10 0 0 0 0 40 10 0
S1017 9-17 VS0920200118 BD0919660623 173 88 102 148 91 80 42 230 1 1.2 150 8.0 245 195 20 0 1 10 1 10 1 1 10 1 0 1 1 20 50 1
S1018 9-18 VS0920200118 BD0919860908 162 63 76 122 79 69 84 110 0 0.8 100 5.4 178 115 10 1 10 10 10 10 10 10 10 0 0 0 0 40 10 0
S1019 10-19 VS1020200119 BD1019591231 167 82 96 142 89 79 44 215 1 1.15 145 7.9 238 185 20 0 10 1 1 10 1 10 1 1 1 1 1 30 50 1
S1020 10-20 VS1020200119 BD1019920115 156 52 67 108 68 58 98 60 0 0.55 80 3.9 150 80 10 1 10 10 10 10 10 10 10 0 0 0 0 50 10 0
;
run;

/*2. data clean*/
data data_correct;
set data;
if ID=" " or eGFR=" " or Proteinuria=" " then delete;
if height<120 or height>220 then height_new=.;
else height_new=height;
if weight<30 or weight>150 then weight_new=.;
else weight_new=weight;
bmi_cor=weight_new/((height_new/100)*(height_new/100));
if bmi_cor>60 then bmi_new=.;
else bmi_new=bmi_cor;
if waist<50 or waist>150 then waist_new=.;
else waist_new=waist;
if sbp<70 or sbp>230 then sbp_new=.;
else sbp_new=sbp;
if dbp<30 or dbp>150 then dbp_new=.;
else dbp_new=dbp;
if hr<40 or hr>150 then hr_new=.;
else hr_new=hr;
age=substr(Date,5,4)*1-substr(Birth,5,4)*1;
in_date=mdy(substr(Date,9,2),substr(Date,11,2),substr(Date,5,4)*1);
if age<20 then delete;
else age_new=age;
survey=scan(No_,1, "-");
run;

/*3. baseline*/
proc sort data=data_correct;
by ID in_date;
run;
data survey_person;set data_correct;
by ID in_date;
if first.ID then seq=0;
retain seq;
seq=seq+1;
if first.ID then output;
run;

/*4. define the category of variables*/
data survey_person_cut;
set survey_person;
if survey in ("1" "5" "6" "7" "9" "12" "14" "16" "17" "23" "24" "25" "26" "28" "29" "31" "33" "34" "35" "36" "37" "38" "39" "40" "41" "42" "44" "45" "46" "47" "48" "49" "51" "53" "54" "55" "58" "59" "61" "62" "63" "64" "65" "67" "68" "70" "72" "73" "76" "79" "81" "83" "85" "86" "87" "89" "90" "91") then urban=1;
else if survey in ("2" "3" "4" "8" "10" "11" "13" "15" "18" "21" "22" "27" "30" "32" "43" "50" "52" "56" "57" "60" "66" "69" "74" "75" "77" "78" "80" "82" "84" "88" "92") then urban=0;
eGFR=eGFR*1;
IF eGFR=. then egfr_group=.;
ELSE IF 0<eGFR<60 then egfr_group=1;
ELSE egfr_group=0;
IF Proteinuria=. then Proteinuria_group=.;
ELSE IF Proteinuria>=150 then Proteinuria_group=1;
ELSE Proteinuria_group=0;
/*upcr group*/
IF Proteinuria=. then upcr_group=.;
ELSE IF 0<=Proteinuria<150 then upcr_group=0;
ELSE IF 150<=Proteinuria<150  then upcr_group=1;
ELSE IF 0<=Proteinuria<150  then upcr_group=2;
ELSE IF Proteinuria>3000  then upcr_group=3;
IF Proteinuria=. or egfr=. then stage_new=.;
ELSE IF 0<=egfr<15 then stage_new=5;
ELSE IF 30>egfr>=15 then stage_new=4;
ELSE IF 60>egfr>=30 then stage_new=3;
ELSE IF 90>egfr>=60 and (Proteinuria>=150) then stage_new=2;
ELSE IF egfr>=90 and (Proteinuria>=150) then stage_new=1;
ELSE IF egfr>=60 and (0<=Proteinuria<150) then stage_new=0;
ELSE stage_new=.;
if eGFR=. then ckd=.;
else if 0<=eGFR <60 then ckd=1;
else if Proteinuria>=150 then ckd=1;
else ckd=0;
IF ckd=0 or P_Kidneydisease=. then aware=.;
ELSE IF ckd=1 and P_Kidneydisease=1 then aware=1;
ELSE IF ckd=1 and P_Kidneydisease=0 then aware=0;
IF stage_new=1 or stage_new=2 or stage_new=3 then late_ckd=0;
ELSE IF stage_new=4 or stage_new=5 then late_ckd=1;
ELSE late_ckd=.;
IF bmi_new=. then  bmi_group=.;
ELSE IF bmi_new<18.5 then bmi_group=0;
ELSE IF 18.5<=bmi_new<24 then bmi_group=1;
ELSE IF 24<=bmi_new<27 then bmi_group=2;
ELSE IF bmi_new>=27 then bmi_group=3;
IF bmi_group=. then overweight=.;
ELSE IF bmi_group<=1 then overweight=0;
ELSE overweight=1;
IF bmi_group=. then obesity=.;
ELSE IF bmi_group<=2 then obesity=0;
ELSE obesity=1;
IF waist_new=. then  waist_group=.;
ELSE IF waist_new<80 and gender=0 then waist_group=0;
ELSE IF waist_new<90 and gender=1 then waist_group=0;
ELSE waist_group=1;
IF sbp_new=. or dbp_new=. then  bp_group=.;
ELSE IF sbp_new>=140 or dbp_new>=90 then bp_group=1;
ELSE bp_group=0;
age2=age_new*age_new;
IF age_new>=65 then age_gp=1;
ELSE IF age_new<65 then age_gp=0;
IF age_new=. then age_gp2="NA";
ELSE IF age_new<40 then age_gp2="20-39";
ELSE IF 40<=age_new<50 then age_gp2="40-49";
ELSE IF 50<=age_new<60 then age_gp2="50-59";
ELSE IF 60<=age_new<70 then age_gp2="60-69";
ELSE IF 70<=age_new then age_gp2="70+";
IF age_new=. then age_gp3="NA";
ELSE IF 20<=age_new<25 then agegroup=4;
ELSE IF 25<=age_new<30 then agegroup=5;
ELSE IF 30<=age_new<35 then agegroup=6;
ELSE IF 35<=age_new<40 then agegroup=7;
ELSE IF 40<=age_new<45 then agegroup=8;
ELSE IF 45<=age_new<50 then agegroup=9;
ELSE IF 50<=age_new<55 then agegroup=10;
ELSE IF 55<=age_new<60 then agegroup=11;
ELSE IF 60<=age_new<65 then agegroup=12;
ELSE IF 65<=age_new<70 then agegroup=13;
ELSE IF 70<=age_new<75 then agegroup=14;
ELSE IF 75<=age_new<80 then agegroup=15;
ELSE IF 80<=age_new<85 then agegroup=16;
ELSE IF 85<=age_new<90 then agegroup=17;
ELSE IF 90<=age_new<95 then agegroup=18;
ELSE IF 95<=age_new<100 then agegroup=19;
ELSE IF 100<=age_new then agegroup=20;
IF gender=. or creatinine_blood=. or age_new=. then egfr_epi=.;
ELSE IF gender=1 & creatinine_blood<=0.9 then egfr_epi=141*(creatinine_blood/0.9)**(-0.411)*0.993**age_new;
ELSE IF gender=1 & creatinine_blood>0.9 then egfr_epi=141*(creatinine_blood/0.9)**(-1.209)*0.993**age_new;
ELSE IF gender=0 & creatinine_blood<=0.7 then egfr_epi=144*(creatinine_blood/0.9)**(-0.329)*0.993**age_new;
ELSE IF gender=0 & creatinine_blood>0.7 then egfr_epi=144*(creatinine_blood/0.9)**(-1.209)*0.993**age_new;
IF Sugar_AC=. then glucose_uncontrolled=.;
ELSE IF Sugar_AC>126 then glucose_uncontrolled=1;
ELSE glucose_uncontrolled=0;
IF Uric_Acid=. then gout_uncontrolled=.;
ELSE IF gender=1 & Uric_Acid>7.5 then gout_uncontrolled=1;
ELSE IF gender=0 & Uric_Acid>6 then gout_uncontrolled=1;
ELSE gout_uncontrolled=0;
IF Cholesterol=. and Triglyceride=. then lipid_uncontrolled=.;
ELSE IF Cholesterol>200 or Triglyceride>150 then lipid_uncontrolled=1;
ELSE lipid_uncontrolled=0;
IF Med_NY=. then China_med=. ;
ELSE IF Med_NY=10 then China_med=0;
ELSE China_med=1;
IF None=. then NoDRmed=. ;
ELSE IF None=1 then NoDRmed=0;
ELSE NoDRmed=1;
IF Painkiller=. or  Liver_Sup=. or Kidney_Sup=. or Diet_Pill=. then NoDRmed2=. ;
ELSE IF Painkiller=1 or  Liver_Sup=1 or Kidney_Sup=1 or Diet_Pill=1 then NoDRmed2=1 ;
ELSE NoDRmed2=0;
IF Painkiller=. or  Liver_Sup=. or Kidney_Sup=. then NoDRmed3=. ;
ELSE IF Painkiller=1 or  Liver_Sup=1 or Kidney_Sup=1 then NoDRmed3=1 ;
ELSE NoDRmed3=0;
IF Smoke_Hist=. then smk=.;
ELSE IF Smoke_Hist=10 then smk=0;
ELSE smk=1;
IF Drink_Hist=. then alcohol=.;
ELSE IF Drink_Hist=10 then alcohol=0;
ELSE alcohol=1;
IF Eat_Hist=. then betelnut=.;
ELSE IF Eat_Hist=10 then betelnut=0;
ELSE betelnut=1;
IF betelnut=1 & alcohol=1 & smk=1 then bad3=3;
ELSE IF (betelnut=1 & alcohol=1 & smk=0) or (betelnut=1 & alcohol=0 & smk=1) or (betelnut=0 & alcohol=1 & smk=1) then bad3=2;
ELSE IF betelnut=0 & alcohol=0 & smk=0 then bad3=0;
ELSE bad3=1;
IF betelnut=1 or  alcohol=1 or smk=1 then bad=1;
ELSE bad=0;
IF glucose_uncontrolled=. and P_DM=. then DM_prev=.;
ELSE IF glucose_uncontrolled=1 then DM_prev=1;
ELSE IF P_DM=1 then DM_prev=1;
ELSE DM_prev=0;
IF gout_uncontrolled=. and P_hyperuricemia=. then Gout_prev=.;
ELSE IF gout_uncontrolled=1 then Gout_prev=1;
ELSE IF P_hyperuricemia=1 then Gout_prev=1;
ELSE Gout_prev=0;
IF lipid_uncontrolled=. and P_hyperlipidemia=. then Lipid_prev=.;
ELSE IF lipid_uncontrolled=1 then Lipid_prev=1;
ELSE IF P_hyperlipidemia=1 then Lipid_prev=1;
ELSE Lipid_prev=0;
IF bp_group=. and P_hypertension=. then Hypertension_prev=.;
IF bp_group=1 then Hypertension_prev=1;
ELSE IF P_hypertension=1 then Hypertension_prev=1;
ELSE Hypertension_prev=0;
IF Educ_level=. then edu=.;
ELSE IF Educ_level=10 then edu=0;
ELSE IF Educ_level=20 then edu=6;
ELSE IF Educ_level=30 then edu=9;
ELSE IF Educ_level=40 then edu=12;
ELSE IF Educ_level=50 then edu=16;
IF edu=. then edu_gp=.;
ELSE IF 0<=edu<12 then edu_gp=0;
ELSE edu_gp=1;
IF waist=. then waist_gp=.;
ELSE IF gender=1 & waist>=90 then waist_gp=1;
ELSE IF gender=0 & waist>=80 then waist_gp=1;
ELSE waist_gp=0;
IF Career=. then Career1=.;
ELSE IF Career=50 then Career1=1;
ELSE Career1=0;
run;
