
DATASET ACTIVATE DataSet1.
FREQUENCIES VARIABLES=gender hypertension heart_disease ever_married work_type Residence_type 
    smoking_status stroke
  /BARCHART FREQ
  /ORDER=ANALYSIS.

RECODE smoking_status (MISSING='4').
EXECUTE.

RECODE gender ('1'=1) ('0'=0) INTO gender_num.
EXECUTE.

AUTORECODE VARIABLES=gender 
  /INTO gender_num
  /PRINT.

RECODE ever_married ('No'=0) ('Yes'=1) INTO ever_married_num.
EXECUTE.

RECODE work_type ('Govt_job'=1) ('Private'=2) ('Self-employed'=3) ('children'=4) ('Never_worked'=5) 
    INTO work_type_num.
EXECUTE.

RECODE Residence_type ('Urban'=1) ('Rural'=2) INTO Residence_type_num.
EXECUTE.

RECODE smoking_status ('never smoked'=1) ('formerly smoked'=2) ('smokes'=3) ('Unknown'=SYSMIS) INTO 
    smoking_status_num.
EXECUTE.

FREQUENCIES VARIABLES=age avg_glucose_level bmi
  /NTILES=4
  /STATISTICS=STDDEV VARIANCE MINIMUM MAXIMUM MEAN MEDIAN MODE SKEWNESS SESKEW KURTOSIS SEKURT
  /HISTOGRAM NORMAL
  /ORDER=ANALYSIS.

DATASET COPY  filtered_cleaned_data.
DATASET ACTIVATE  filtered_cleaned_data.
FILTER OFF.
USE ALL.
SELECT IF (NOT MISSING(bmi)).
EXECUTE.
DATASET ACTIVATE  DataSet1.

DATASET ACTIVATE filtered_cleaned_data.
RECODE age (Lowest thru 18=1) (19 thru 35=2) (36 thru 55=3) (56 thru 75=4) (76 thru Highest=5) INTO 
    age_bucket.
EXECUTE.

RECODE bmi (Lowest thru 18.4=1) (18.5 thru 24.9=2) (25 thru 29.9=3) (30 thru Highest=4) INTO 
    bmi_bucket.
EXECUTE.

FREQUENCIES VARIABLES=age_bucket bmi_bucket
  /BARCHART PERCENT
  /ORDER=ANALYSIS.

FREQUENCIES VARIABLES=age_bucket bmi_bucket hypertension heart_disease stroke gender_num 
    ever_married_num work_type_num Residence_type_num smoking_status_num
  /BARCHART FREQ
  /ORDER=ANALYSIS.

FREQUENCIES VARIABLES=age bmi
  /FORMAT=NOTABLE
  /NTILES=4
  /STATISTICS=STDDEV VARIANCE MINIMUM MAXIMUM MEAN MEDIAN MODE SKEWNESS SESKEW KURTOSIS SEKURT
  /HISTOGRAM NORMAL
  /ORDER=ANALYSIS.

* Chart Builder.
GGRAPH
  /GRAPHDATASET NAME="graphdataset" VARIABLES=bmi MISSING=LISTWISE REPORTMISSING=NO
  /GRAPHSPEC SOURCE=INLINE.
BEGIN GPL
  SOURCE: s=userSource(id("graphdataset"))
  DATA: bmi=col(source(s), name("bmi"))
  DATA: id=col(source(s), name("$CASENUM"), unit.category())
  GUIDE: axis(dim(2), label("bmi"))
  ELEMENT: schema(position(bin.quantile.letter(1*bmi)), label(id))
END GPL.

DATASET ACTIVATE DataSet1.
CROSSTABS
  /TABLES=hypertension BY stroke
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ 
  /CELLS=COUNT
  /COUNT ROUND CELL.




DATASET ACTIVATE DataSet1.
CROSSTABS
  /TABLES=heart_disease BY stroke
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ PHI RISK 
  /CELLS=COUNT ROW 
  /COUNT ROUND CELL.

CROSSTABS
  /TABLES=gender_num BY stroke
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ PHI RISK 
  /CELLS=COUNT ROW 
  /COUNT ROUND CELL.

CROSSTABS
  /TABLES=ever_married_num BY stroke
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ PHI RISK 
  /CELLS=COUNT ROW 
  /COUNT ROUND CELL.

CROSSTABS
  /TABLES=work_type_num BY stroke
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ PHI RISK 
  /CELLS=COUNT ROW 
  /COUNT ROUND CELL.

CROSSTABS
  /TABLES=Residence_type_num BY stroke
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ PHI RISK 
  /CELLS=COUNT ROW 
  /COUNT ROUND CELL.

CROSSTABS
  /TABLES=smoking_status_num BY stroke
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ PHI RISK 
  /CELLS=COUNT ROW 
  /COUNT ROUND CELL.

DATASET ACTIVATE DataSet1.
CROSSTABS
  /TABLES=age_bucket BY stroke
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ PHI RISK 
  /CELLS=COUNT ROW 
  /COUNT ROUND CELL.

DATASET ACTIVATE DataSet1.
CROSSTABS
  /TABLES=bmi_bucket BY stroke
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ PHI RISK 
  /CELLS=COUNT ROW 
  /COUNT ROUND CELL.

NPAR TESTS
  /M-W= age BY stroke(0 1)
  /MISSING ANALYSIS.

EXAMINE VARIABLES=age BY stroke
  /PLOT NONE
  /STATISTICS DESCRIPTIVES
  /CINTERVAL 95
  /MISSING LISTWISE
  /NOTOTAL.

EXAMINE VARIABLES=avg_glucose_level bmi
  /PLOT BOXPLOT NPPLOT
  /COMPARE GROUPS
  /STATISTICS DESCRIPTIVES
  /CINTERVAL 95
  /MISSING LISTWISE
  /NOTOTAL.



NPAR TESTS
  /M-W= avg_glucose_level bmi BY stroke(0 1)
  /MISSING ANALYSIS.

EXAMINE VARIABLES=avg_glucose_level bmi BY stroke
  /PLOT NONE
  /STATISTICS DESCRIPTIVES
  /CINTERVAL 95
  /MISSING LISTWISE
  /NOTOTAL.

*Create a weight variable for imbalanced target.
IF (stroke = 0) stroke_weight = 1.044.
IF (stroke = 1) stroke_weight = 23.48.
EXECUTE.

DATASET ACTIVATE DataSet1.
WEIGHT BY stroke_weight.

LOGISTIC REGRESSION VARIABLES stroke
  /METHOD=ENTER age bmi gender hypertension heart_disease ever_married work_type Residence_type 
    avg_glucose_level smoking_status 
  /CONTRAST (gender)=Indicator(1)
  /CONTRAST (ever_married)=Indicator(1)
  /CONTRAST (work_type)=Indicator(1)
  /CONTRAST (Residence_type)=Indicator(1)
  /CONTRAST (smoking_status)=Indicator(1)
  /CONTRAST (hypertension)=Indicator(1)
  /CONTRAST (heart_disease)=Indicator(1)
  /SAVE=PRED PGROUP
  /PRINT=GOODFIT CI(95)
  /CRITERIA=PIN(0.05) POUT(0.10) ITERATE(20) CUT(0.5).

RECODE work_type_num (1=1) (2=1) (3=2) (4=3) (5=3) INTO work_type_merged.
EXECUTE.

DATASET ACTIVATE DataSet1.
LOGISTIC REGRESSION VARIABLES stroke
  /METHOD=ENTER age hypertension heart_disease avg_glucose_level bmi gender_num ever_married_num 
    Residence_type_num smoking_status_num work_type_merged age_bucket bmi_bucket 
  /CONTRAST (hypertension)=Indicator(1)
  /CONTRAST (heart_disease)=Indicator(1)
  /CONTRAST (gender_num)=Indicator(1)
  /CONTRAST (ever_married_num)=Indicator(1)
  /CONTRAST (Residence_type_num)=Indicator(1)
  /CONTRAST (smoking_status_num)=Indicator(1)
  /CONTRAST (work_type_merged)=Indicator(1)
  /CONTRAST (age_bucket)=Indicator(1)
  /CONTRAST (bmi_bucket)=Indicator(1)
  /SAVE=PRED PGROUP COOK LEVER
  /CLASSPLOT
  /PRINT=GOODFIT CI(95)
  /CRITERIA=PIN(0.05) POUT(0.10) ITERATE(20) CUT(0.5).

COMPUTE int_age_hyper = age * hypertension.
COMPUTE int_bmi_hyper = bmi * hypertension.
EXECUTE.

IF (stroke = 0) stroke_weight= 0.52.
IF (stroke = 1) stroke_weight= 11.74.
EXECUTE.




LOGISTIC REGRESSION VARIABLES stroke
  /METHOD=ENTER hypertension heart_disease avg_glucose_level gender_num ever_married_num 
    Residence_type_num smoking_status_num log_age log_bmi work_type_num 
  /CONTRAST (hypertension)=Indicator(1)
  /CONTRAST (heart_disease)=Indicator(1)
  /CONTRAST (gender_num)=Indicator(1)
  /CONTRAST (ever_married_num)=Indicator(1)
  /CONTRAST (Residence_type_num)=Indicator(1)
  /CONTRAST (smoking_status_num)=Indicator(1)
  /CONTRAST (work_type_num)=Indicator(1)
  /CLASSPLOT
  /PRINT=GOODFIT CI(95)
  /CRITERIA=PIN(0.05) POUT(0.10) ITERATE(20) CUT(0.5).

DATASET ACTIVATE DataSet1.
WEIGHT BY stroke_weight.

LOGISTIC REGRESSION VARIABLES stroke
  /METHOD=ENTER hypertension heart_disease avg_glucose_level smoking_status_num log_age 
    work_type_num gender_num 
  /CONTRAST (hypertension)=Indicator(1)
  /CONTRAST (heart_disease)=Indicator(1)
  /CONTRAST (smoking_status_num)=Indicator(1)
  /CONTRAST (work_type_num)=Indicator(1)
  /CONTRAST (gender_num)=Indicator(1)
  /SAVE=PRED PGROUP
  /CLASSPLOT
  /PRINT=GOODFIT CI(95)
  /CRITERIA=PIN(0.05) POUT(0.10) ITERATE(20) CUT(0.5).

ROC PRE_1 BY stroke (1)
  /PLOT=CURVE
  /PRINT=SE COORDINATES
  /CRITERIA=CUTOFF(INCLUDE) TESTPOS(LARGE) DISTRIBUTION(FREE) CI(95)
  /MISSING=EXCLUDE.

ROC PRE_1 BY stroke (1)
  /PLOT=CURVE(REFERENCE)
  /PRINT=SE
  /CRITERIA=CUTOFF(INCLUDE) TESTPOS(LARGE) DISTRIBUTION(FREE) CI(95)
  /MISSING=EXCLUDE.

ROC PRE_1 BY stroke (1)
  /PLOT=CURVE(REFERENCE)
  /PRINT=SE COORDINATES
  /CRITERIA=CUTOFF(INCLUDE) TESTPOS(LARGE) DISTRIBUTION(FREE) CI(95)
  /MISSING=EXCLUDE.

COMPUTE final_pred=PRE_1 >= 0.5476.
EXECUTE.

CROSSTABS
  /TABLES=stroke BY final_pred
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW 
  /COUNT ROUND CELL
  /BARCHART.

DATASET ACTIVATE DataSet1.
GRAPH
  /PIE=PCT BY stroke
  /MISSING=REPORT
  /TITLE='Figure 1. Stroke Distribution (Target Variable)'.

DATASET ACTIVATE DataSet1.
GRAPH
  /HISTOGRAM(NORMAL)=avg_glucose_level
  /TITLE='Figure 3. Average Glucose Level Distribution'.

GRAPH
  /BAR(SIMPLE)=PCT BY hypertension
  /TITLE='Figure 4a. Hypertension Prevalence'.

GRAPH
  /BAR(SIMPLE)=PCT BY heart_disease
  /TITLE='Figure 4a. Heart Disease Prevalence'.

GRAPH
  /BAR(SIMPLE)=PCT BY smoking_status_num
  /MISSING=REPORT
  /TITLE='Figure 5a. Smoking Status'.

DATASET ACTIVATE DataSet1.
GRAPH
  /BAR(SIMPLE)=PCT BY work_type_num
  /MISSING=REPORT
  /TITLE='Figure 5b. Work Type Distribution'.
