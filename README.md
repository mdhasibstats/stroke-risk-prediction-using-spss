# Stroke Risk Assessment: Data Analysis and Predictive Modeling in SPSS

> **To develop a predictive model for identifying individuals at high risk of stroke using demographic, medical, and lifestyle variables.**

---

### Dataset Description

The stroke dataset is a real-world medical dataset designed to predict the likelihood of a patient experiencing a stroke based on demographic and clinical features.  
It combines lifestyle, health, and physiological variables, making it suitable for both statistical modeling and machine learning.

#### Key Characteristics:

- **Size:** The study included a total of 4,908 participants. The sample was 59% female and 41% male.
- **Target Variable:** `stroke` (1 = Stroke, 0 = No Stroke)
- **Imbalance:** Strongly imbalanced (≈ 4.3% stroke cases, 95.7% non-stroke)

#### Variables Included:

| Variable                      | Category / Statistic | Frequency     | Percent / Range   |
| ----------------------------- | -------------------- | ------------- | ----------------- |
| **Gender**                    | Female               | 2897          | 59.0%             |
|                               | Male                 | 2011          | 41.0%             |
| **Hypertension**              | No                   | 4457          | 90.8%             |
|                               | Yes                  | 451           | 9.2%              |
| **Heart Disease**             | No                   | 4665          | 95.0%             |
|                               | Yes                  | 243           | 5.0%              |
| **Work Type**                 | Private              | 2810          | 57.3%             |
|                               | Self-employed        | 775           | 15.8%             |
|                               | Government job       | 630           | 12.8%             |
|                               | Children             | 671           | 13.7%             |
|                               | Never worked         | 22            | 0.4%              |
| **Marital Status**            | Married              | 3204          | 65.3%             |
|                               | Not married          | 1704          | 34.7%             |
| **Residence Type**            | Urban                | 2490          | 50.7%             |
|                               | Rural                | 2418          | 49.3%             |
| **Smoking Status**            | Never smoked         | 1852          | 37.7%             |
|                               | Formerly smoked      | 836           | 17.0%             |
|                               | Smokes               | 737           | 15.0%             |
|                               | Unknown              | 1483          | 30.2%             |
| **Stroke**                    | No                   | 4699          | 95.7%             |
|                               | Yes                  | 209           | 4.3%              |
| **Age (years)**               | Mean (SD)            | 42.87 (22.56) | Range: 0.08–82    |
| **BMI**                       | Mean (SD)            | 28.79 (7.56)  | Range: 10–60      |
| **Avg Glucose Level (mg/dL)** | Mean (SD)            | 105.3 (44.43) | Range: 55.1–271.7 |

---

## Project Folder Structure

stroke-prediction-analysis-using-spss/

```
│
├── data/
│ ├── raw/ # Original raw dataset
│ └── cleaned/ # Cleaned dataset ready for analysis
├── Syntax.sps # SPSS syntax file for all analyses
├── Output_file.spv # SPSS output with tables and graphs
├── report/ # Client-ready report files
│ ├── Stroke_Report.docx
│ └── Stroke_Report.pdf
├── images/ # Graphs and visualizations from SPSS
└── README.md # Project documentation
```

---

# 1. UNIVARIATE Analysis

![Chi-Square Table](images/pie_chart_stroke.png)

![Chi-Square Table](images/age_distr_histogram.png)
![Chi-Square Table](images/histrogram_avg_glucose_level.png)
![Chi-Square Table](images/bar_chart_hypertension.png)
![Chi-Square Table](images/bar_chart_heart_disease.png)
![Chi-Square Table](images/bar_chart_smoking_status.png)
![Chi-Square Table](images/bar_chart_work_type.png)

---

# 2. BIVARIATE Analysis

### Chi-Square test (Hypertension VS Stroke)

![Chi-Square Table](images/hypertension_stroke_contingency_table.png)

**Report:**

> Hypertension was found to be a strong risk factor for stroke. Among patients without hypertension, only 3.3% experienced a stroke, compared to 13.3% among those with hypertension. The association was statistically significant (Chi-Square test, p < 0.001). The odds ratio was 4.4 (95% CI: 3.2–6.1), meaning hypertensive patients were more than four times as likely to experience a stroke compared to non-hypertensive patients. However, the overall strength of association was modest (Cramer’s V = 0.143), indicating that while hypertension is important, other factors also contribute to stroke risk.

---

### Chi-Square test (Heart Disease VS Stroke)

![Chi-Square Table](images/heart_disease_stroke_contingency_table.png)

**Report:**

> Heart disease is a significant risk factor for stroke. Among patients without heart disease, only 3.6% experienced a stroke, whereas 16.5% of patients with heart disease had a stroke. This difference is statistically significant (Chi-Square p < 0.001). The odds ratio of 5.24 (95% CI: 3.61–7.61) indicates that patients with heart disease are more than five times as likely to experience a stroke compared to those without heart disease.

---

### Chi-Square test (Gender VS Stroke)

![Chi-Square Table](images/gender_stroke_contingency_table.png)

**Report:**

> In our analysis, stroke occurrence was similar for females and males, with 4.1% of females and 4.4% of males experiencing a stroke. The difference was not statistically significant (Chi-Square p = 0.629), indicating that gender does not appear to influence stroke risk in this dataset. Gender alone does not seem to be a risk factor for stroke. Preventive strategies should focus on other modifiable risk factors such as hypertension and heart disease.

---

### Chi-Square test (Marital Status VS Stroke)

![Chi-Square Table](images/marital_status_stroke_contingency_table.png)

**Report:**

> Stroke occurrence was higher among ever-married individuals (5.8%) compared to those who never married (1.3%). This difference was statistically significant (Chi-Square p < 0.001). The odds ratio of 4.5 (95% CI: 2.91–6.98) indicates that ever-married individuals are over four times more likely to experience a stroke compared to never-married individuals. Although the effect size is modest (Cramer’s V = 0.105), marital status appears to be a notable risk factor in this population.

---

### Chi-Square test (Work Type VS Stroke)

![Chi-Square Table](images/work_type_stroke_contingency_table.png)

**Report:**

> Stroke occurrence varies by work type. Among self-employed individuals, 6.8% experienced a stroke, which is higher than other work types, while children and never-worked groups had almost no strokes. The association between work type and stroke was statistically significant (Chi-Square p < 0.001), although the overall strength of association is small (Cramer’s V = 0.092).

---

### Chi-Square test (Residence Type VS Stroke)

![Chi-Square Table](images/residence_type_stroke_contingency_table.png)

**Report:**

> Stroke occurrence was similar among urban (4.4%) and rural (4.1%) residents. This difference was not statistically significant (Chi-Square p = 0.675), and the odds ratio (0.94, 95% CI: 0.71–1.24) confirms that residence type does not influence stroke risk in this population.

---

### Chi-Square test (Smoking Status VS Stroke)

![Chi-Square Table](images/smoking_status_stroke_contingency_table.png)

**Report:**

> Stroke occurrence varies slightly by smoking status. Among never smokers, 4.5% experienced a stroke, compared to 6.8% among those who formerly smoked and 5.3% among current smokers. The association between smoking status and stroke was statistically significant (Chi-Square p = 0.049), although the strength of the association is very small (Cramer’s V = 0.042).

---

### Chi-Square test (Age Group VS Stroke)

![Chi-Square Table](images/age_group_stroke_contingency_table.png)

**Report:**

> Age group was significantly associated with stroke occurrence (χ²(4) = 348.16, p < .001). Stroke prevalence increased steadily with age, from near 0% among children and young adults to 18.6% among the elderly. The strength of the association was moderate (Cramer’s V = 0.27), indicating that age is a major risk factor for stroke.

---

### Chi-Square test (BMI Category VS Stroke)

![Chi-Square Table](images/bmi_category_stroke_contingency_table.png)

**Report:**

> BMI group was significantly associated with stroke occurrence (χ²(3) = 26.58, p < .001). Stroke prevalence increased from 2.8% in the normal-weight group to 5.1–5.3% in overweight and obese groups. However, the strength of association was small (Cramer’s V = 0.07), suggesting that while higher BMI is linked to increased stroke risk, its effect is weaker than other factors such as age or hypertension.

---

### Mann-Whitney U test (Age VS Stroke)

![Chi-Square Table](images/age_stroke_mann_whitney_test_table.png)

**Report:**

> Age was significantly associated with stroke occurrence. Stroke patients were substantially older than non-stroke patients, with a median age of 70 years compared to 43 years for non-stroke patients (Mann-Whitney U = 161,020, Z = -16.47, p < .001). This indicates that older individuals are at considerably higher risk of stroke.

---

### Mann-Whitney U test (AVG Glucose Level AND BMI VS Stroke)

![Chi-Square Table](images/bmi_and_avg_glucose_stroke_mann_whitney_test_table.png)

**Report:**

> Both BMI and average glucose level were significantly associated with stroke occurrence. Stroke patients had higher median average glucose levels (106.58 mg/dL) compared to non-stroke patients (91.21 mg/dL), Mann-Whitney U = 367,892, Z = -6.14, p < .001, indicating that elevated glucose is strongly linked to stroke risk. Similarly, BMI was higher in stroke patients (median = 29.7) than in non-stroke patients (median = 27.9), Mann-Whitney U = 410,546, Z = -3.96, p < .001, suggesting that overweight and obesity may contribute to stroke risk.These results highlight that both higher glucose levels and higher BMI are important numeric risk factors for stroke in this population.

---

## Summary Tables:

> ### For Numerical Variables:

| Variable          | Stroke = No (Median) | Stroke = Yes (Median) | Test Used      | p-value | Notes / Interpretation                                                              |
| ----------------- | -------------------- | --------------------- | -------------- | ------- | ----------------------------------------------------------------------------------- |
| Age               | 43                   | 70                    | Mann-Whitney U | <0.001  | Significant; older age strongly associated with stroke; effect is major risk factor |
| BMI               | 27.9                 | 29.7                  | Mann-Whitney U | <0.001  | Significant; higher BMI linked to higher stroke prevalence; effect smaller than age |
| Avg Glucose Level | 91.21                | 106.58                | Mann-Whitney U | <0.001  | Significant; higher glucose levels associated with stroke; moderate effect          |

---

> ### For Categorical Variables:

| Variable       | Stroke Prevalence (%)                                                            | Statistical Test | p-value | Effect Size (Cramer’s V) | Notes / Interpretation                                                                                           |
| -------------- | -------------------------------------------------------------------------------- | ---------------- | ------- | ------------------------ | ---------------------------------------------------------------------------------------------------------------- |
| Hypertension   | No: 3.3% <br> Yes: 13.3%                                                         | Chi-Square       | <0.001  | 0.143 (modest)           | Significant; hypertensive patients are >4x more likely to experience stroke (OR = 4.44, 95% CI: 3.23–6.09)       |
| Heart Disease  | No: 3.6% <br> Yes: 16.5%                                                         | Chi-Square       | <0.001  | 0.138 (modest)           | Significant; patients with heart disease are >5x more likely to experience stroke (OR = 5.24, 95% CI: 3.61–7.61) |
| Gender         | Female: 4.1% <br> Male: 4.4%                                                     | Chi-Square       | 0.629   | 0.006 (none)             | Not significant; gender does not influence stroke risk                                                           |
| Marital Status | Never: 1.3% <br> Ever: 5.8%                                                      | Chi-Square       | <0.001  | 0.105 (modest)           | Significant; ever-married individuals >4x higher odds (OR = 4.50, 95% CI: 2.91–6.98)                             |
| Work Type      | Govt: 4.4%, Private: 4.5%, Self-employed: 6.8%, Children: 0.1%, Never worked: 0% | Chi-Square       | <0.001  | 0.092 (small)            | Significant; self-employed have slightly higher stroke prevalence; children/never worked almost none             |
| Residence Type | Urban: 4.4% <br> Rural: 4.1%                                                     | Chi-Square       | 0.675   | 0.006 (none)             | Not significant; residence does not influence stroke risk                                                        |
| Smoking Status | Never: 4.5% <br> Former: 6.8% <br> Smokes: 5.3%                                  | Chi-Square       | 0.049   | 0.042 (very small)       | Slightly higher prevalence among former/current smokers; very small effect                                       |
| Age Group      | Child: 0.1%, Young Adult: 0.1%, Adult: 2.3%, Senior: 8%, Elderly: 18.6%          | Chi-Square       | <0.001  | 0.266 (moderate)         | Strong association; stroke risk increases with age                                                               |
| BMI Group      | Underweight: 0.3%, Normal: 2.8%, Overweight: 5.3%, Obese: 5.1%                   | Chi-Square       | <0.001  | 0.074 (small)            | Higher BMI linked to higher stroke risk; effect weaker than age or hypertension                                  |

---

# 3. Multivariate Analysis (Logistic Regression Model)

### Methodology & Data Processing

To ensure model robustness, several advanced data preparation techniques were employed:

- **Addressing Class Imbalance:**  
  The initial data showed a severe imbalance (**95.7% No Stroke vs. 4.3% Stroke**).  
  This was mitigated using _Inverse Proportional Weighting_, which artificially balanced the class distribution during model training to prevent bias towards the majority class.

- **Handling Non-Linearity:**  
  Preliminary analysis revealed that the relationship between age and stroke risk was not linear.  
  To capture the true nature of this relationship, a _logarithmic transformation_ was applied to the age variable (`log_age`), which significantly improved model fit.

- **Categorical Encoding:**  
  All categorical variables (e.g., `smoking_status`, `work_type`) were declared as factors in the model,  
  with the most common category set as the _reference group_ for interpretation.

---

### Table 1: Overall Model Significance

| Test            | Chi-Square | df  | p-value | Interpretation                                                                                                                           |
| --------------- | ---------- | --- | ------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| Omnibus Test    | 1456.919   | 9   | < 0.001 | The model is statistically highly significant. It is vastly superior to a null model with no predictors.                                 |
| Hosmer-Lemeshow | 39.459     | 8   | < 0.001 | Suggests a slight deviation between predicted and observed risks. This is common in large samples and is offset by strong other metrics. |

---

### Table 2: Model Explanatory Power

| Metric         | Value | Interpretation                                                             |
| -------------- | ----- | -------------------------------------------------------------------------- |
| Cox & Snell R² | 0.321 | The model explains approximately 32.1% of the variance in stroke risk.     |
| Nagelkerke R²  | 0.431 | A more conservative measure, indicating a good fit for a biological model. |

---

### Table 3: Detailed Analysis of Predictor Variables

| Predictor         | Category        | B      | Sig.   | Odds Ratio (Exp(B)) | Interpretation (vs. Reference Category)                                             |
| ----------------- | --------------- | ------ | ------ | ------------------- | ----------------------------------------------------------------------------------- |
| log_age           | (Continuous)    | 4.211  | < .001 | 67.45               | The strongest predictor. The odds of stroke increase exponentially with age.        |
| hypertension      | Yes             | 0.712  | < .001 | 2.04                | Having hypertension more than doubles the odds of stroke.                           |
| smoking_status    | formerly smoked | 0.198  | 0.039  | 1.22                | Increases odds by 22% compared to never smoking.                                    |
|                   | smokes          | 0.491  | < .001 | 1.63                | Increases odds by 63% compared to never smoking.                                    |
| heart_disease     | Yes             | 0.401  | 0.003  | 1.49                | Increases odds by 49%.                                                              |
| work_type         | Private         | 0.345  | 0.003  | 1.41                | Increases odds by 41% compared to Govt job.                                         |
|                   | Self-employed   | 0.111  | 0.408  | 1.12                | Not a statistically significant predictor.                                          |
| avg_glucose_level | (Continuous)    | 0.004  | < .001 | 1.004               | For each unit increase, odds increase by 0.4%. Clinically significant over a range. |
| gender_num        | Male            | -0.239 | 0.005  | 0.79                | Males have 21% lower odds of stroke than females.                                   |

**Reference Categories:**

- smoking_status = never smoked
- work_type = Govt_job
- hypertension = No
- heart_disease = No
- gender_num = Female

---

![ROC Curve](images/roc_curve.png)

### Model Validation & Deployment Strategy

The model was validated using a ROC curve, and an optimal operating threshold was selected to maximize clinical utility.

- **Discriminatory Power:** The Area Under the Curve (AUC) was **0.828**, indicating the model has **82.8% accuracy** in distinguishing between stroke and non-stroke cases.
- **Threshold Selection:** The default threshold of 0.50 is often suboptimal for imbalanced data. The optimal cutpoint was identified as **0.55**, which balances the critical need for high detection with a manageable false positive rate.

### Performance at Deployment Threshold (0.55)

| Metric               | Value | Interpretation                                                                              |
| -------------------- | ----- | ------------------------------------------------------------------------------------------- |
| Sensitivity (Recall) | 82.8% | The model correctly identifies 82.8% of all true stroke cases.                              |
| Specificity          | 69.0% | The model correctly identifies 69.0% of healthy individuals.                                |
| False Positive Rate  | 31.0% | The trade-off for high sensitivity is that 31% of individuals flagged will be false alarms. |

---

### Table 4: Final Deployment Performance

| Metric              | Value | Clinical Interpretation                                                                                 |
| ------------------- | ----- | ------------------------------------------------------------------------------------------------------- |
| Sensitivity         | 82.8% | Excellent detection rate. Captures the vast majority of true stroke cases.                              |
| Specificity         | 69.0% | Good specificity. Correctly identifies most healthy individuals.                                        |
| False Positive Rate | 31.0% | Acceptable trade-off. For every 10 people flagged, ~3 will be false alarms requiring minimal screening. |
| Precision           | 13.2% | Expected for a rare event; emphasizes the model's role as a screening, not diagnostic, tool.            |

---

## 🙋‍♂️ Author

**Md. Hasib** <br>
_BSc Statistics Student, University of Chittagong_ <br>
- Email: mdhasib.stats@gmail.com <br>
- GitHub: [@mdhasibstats](https://github.com/mdhasibstats) <br>
- Website: [mdhasibstats.github.io](https://mdhasibstats.github.io/)



---
