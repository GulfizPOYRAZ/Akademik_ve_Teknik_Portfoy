# Diabetes Prediction: Statistical Model Performance Evaluation

![Diabetes Prediction Portfolio](Portfolio_Cover.png)

**Author:** Gülfiz Poyraz  
**Project type:** Independent Portfolio Project | Health Data Analytics & Biostatistics  
**Completion date:** 19 December 2026

## Overview

This project compares two logistic regression models for classification of the recorded diabetes label using the publicly listed Kaggle Diabetes Prediction Dataset.

It demonstrates statistical analysis planning, data quality assessment, leakage-aware internal validation, diagnostic performance evaluation, subgroup analysis and reproducible scientific reporting.

- **Model A:** Eight input variables, including HbA1c and blood glucose measurements.
- **Model B:** Six input variables, excluding both laboratory measurements.

This is an independent portfolio project, not an independently validated clinical diagnostic tool.

## Dataset and Methods

Source: [Diabetes Prediction Dataset (Kaggle)](https://www.kaggle.com/datasets/iammustafatz/diabetes-prediction-dataset)

| Dataset stage | Records |
|---|---:|
| Original dataset | 100,000 |
| After removal of exact duplicate rows | 96,146 |
| Training | 58,760 |
| Validation | 18,372 |
| Test | 19,014 |

### Statistical Methodology

- Exploratory data analysis and data quality assessment
- Statistical Analysis Plan (SAP)
- Stratified group-based data splitting
- Training-only preprocessing
- Logistic regression modeling
- Validation-based Youden J threshold selection
- Locked-model test evaluation
- ROC-AUC and precision-recall analysis
- 2,000 grouped bootstrap replicates
- Paired bootstrap comparison of ROC-AUC
- Wilson confidence intervals
- Age and gender subgroup analysis
- Exploratory fairness assessment
- BMI sensitivity analysis
- SHA-256 integrity verification
- Reproducibility checks

Groups were defined using shared input profiles rather than verified patient identifiers. Both models were evaluated on the same test dataset using locked decision thresholds.

## Key Results

### Internal Test Performance

| Metric | Model A | Model B |
|---|---:|---:|
| ROC-AUC | 0.9613 | 0.8255 |
| ROC-AUC, 95% grouped bootstrap CI | 0.9571–0.9653 | 0.8153–0.8351 |
| Average Precision | 0.8219 | 0.3071 |
| Sensitivity | 90.48% | 85.08% |
| Specificity | 86.34% | 65.55% |
| Precision (PPV) | 39.44% | 19.54% |
| Balanced Accuracy | 88.41% | 75.31% |

### Paired Model Comparison

The paired ROC-AUC difference between Model A and Model B was **0.1358**, with a 95% confidence interval of **0.1268–0.1452**.

Model A demonstrated higher discrimination within the evaluated dataset. However, potential target leakage associated with laboratory variables must be considered when interpreting this difference.

### Subgroup and Fairness Analysis

Exploratory subgroup assessments identified differences in model performance across age and gender categories.

In the age 65+ subgroup, Model B achieved 99.74% sensitivity but only 3.43% specificity.

This finding highlights the importance of evaluating subgroup performance rather than relying exclusively on aggregate metrics.

The observed differences are descriptive and do not establish causal discrimination or clinical fairness.

### BMI Sensitivity Analysis

| Evaluation scenario | Model A ROC-AUC | Model B ROC-AUC |
|---|---:|---:|
| Full test dataset | 0.9613 | 0.8255 |
| Excluding BMI = 27.32 | 0.9624 | 0.8270 |
| Only BMI = 27.32 | 0.9552 | 0.8163 |
| Excluding BMI outliers | 0.9607 | 0.8218 |
| Only BMI outliers | 0.9456 | 0.7719 |

Model A retained its ROC-AUC advantage across all examined BMI scenarios.

Models and decision thresholds remained fixed throughout these analyses. No retraining was performed.

## Quality Assurance and Reproducibility

| Quality control | Result |
|---|---:|
| SHA-256 integrity checks | 4/4 passed |
| Locked-model prediction reproducibility | 12/12 passed |
| Detailed Excel content comparisons | 33/33 passed |
| Total original Excel worksheets | 56 |
| Documented SAP method extensions | 6 |
| Documented technical corrections | 1 |

Detailed content verification covered 33 of the 56 original Excel worksheets.

These results represent recorded project quality checks within the original analysis environment, not an independent third-party audit.

## Project Files

| File | Description |
|---|---|
| [Statistical Analysis Report](Diabetes_Statistical_Analysis_Report_EN_PUBLIC.pdf) | English scientific report covering methodology, results and limitations |
| [Python Analysis Notebook](Diabetes_Prediction_ROC_AUC_Analysis_EN_PUBLIC.ipynb) | Analysis workflow with stored outputs removed and local execution paths |
| [Summary Results Workbook](Diabetes_Analysis_Results_EN_PUBLIC.xlsx) | 25 worksheets of selected aggregate results and methodological documentation |
| [Data Dictionary](Diabetes_Data_Dictionary_EN.docx) | Variable definitions and dataset documentation |
| [Portfolio Cover](Portfolio_Cover.png) | Visual project summary |
| [requirements.txt](requirements.txt) | Python dependencies and recorded library versions |
| [.gitignore](.gitignore) | Local private file exclusions |

## Data Access and Publication Policy

The Kaggle dataset card states:

**Data files © Original Authors.**

Express redistribution permission has not been established.

Therefore, the following files are not distributed through this repository:

- Original source dataset
- Cleaned record-level data
- Individual split assignments
- Individual model predictions
- Original serialized model package
- Full internal analysis workbook

The public workbook contains selected aggregate results and methodological documentation. Detailed curve coordinates, bootstrap draws, sparse subgroup categories and subgroup-level record and confusion counts are omitted.

The public report also excludes detailed results for small subgroups.

These measures reduce unnecessary disclosure but do not constitute certification of anonymization.

Source data rights remain with the original rights holders. No license for the source dataset is granted by this repository.

## Local Reproduction

### 1. Obtain the Dataset

Download the original dataset separately from Kaggle, subject to its applicable terms:

[Diabetes Prediction Dataset](https://www.kaggle.com/datasets/iammustafatz/diabetes-prediction-dataset)

Place the CSV file in the notebook working directory using the following filename:

`diabetes_prediction_dataset.csv`

Do not commit this file to Git.

### 2. Install Dependencies

Run:

`pip install -r requirements.txt`

Open the public notebook in Jupyter Notebook or Google Colab.

When using Colab, upload the dataset only to your private runtime.

### 3. Execute the Analysis

Run the notebook cells in order.

Cell 1 verifies the historical source data SHA-256 and creates a unique local execution directory:

`.private_runs/run_*`

Detailed generated outputs remain in this directory. Do not publish these files or commit executed notebook outputs containing record-level data.

Cell 24 locks the locally trained models before test evaluation and compares the newly serialized model hash with the historical reference.

A different hash requires investigation before claiming reproduction of the historical artifact.

Only load trusted, locally generated Joblib files.

### 4. Compare Results

Compare the generated results with the historical aggregate workbook and review the notebook assertions.

The public notebook was syntax- and structure-checked but has not been executed end-to-end in a fresh environment.

### Recorded Software Versions

| Library | Version |
|---|---|
| pandas | 2.2.3 |
| scikit-learn | 1.6.1 |

Other dependency versions were not fully recorded. The requirements file is not a complete environment lock.

### Historical SHA-256 References

**Original CSV:**

`f233fc470e904201f35310d061cb46ca0a6bc7ca5c3e428b769fb4f87f69929b`

**Original locked model package:**

`e3c4e4d582724fa08befa11ee4f47aee73315d8bdc2d511155f29525530c478f`

The original locked model package is not distributed.

## Scientific Limitations

- The original clinical provenance and label-generation process have not been independently verified.
- Laboratory variables may be involved in the definition of the recorded diabetes label, creating potential target leakage.
- Verified patient identifiers are unavailable.
- Group-based splitting reduces shared-profile overlap but cannot establish patient-level independence.
- No independent external clinical validation was performed.
- Sponsor blinding was not implemented.
- Some demographic subgroups have insufficient observations for reliable inference.
- No multiplicity correction was applied to exploratory subgroup intervals.
- Reproducibility checks do not independently establish scientific validity.
- Results do not demonstrate prospective diabetes risk prediction or clinical utility.

## Skills Demonstrated

- Health Data Analytics
- Biostatistics
- Statistical Analysis Planning
- Python
- pandas
- scikit-learn
- Data Cleaning and Quality Assessment
- Logistic Regression
- Diagnostic Performance Evaluation
- ROC-AUC and Precision-Recall Analysis
- Grouped and Paired Bootstrap
- Wilson Confidence Intervals
- Subgroup and Fairness Analysis
- Sensitivity Analysis
- SHA-256 Integrity Verification
- Reproducible Research
- Excel Reporting
- Scientific Report Writing

## Author

**Gülfiz Poyraz**

Business Intelligence & Data Analytics

Independent Portfolio Project — December 2026

---

*This project was developed for professional portfolio and educational purposes. It is not intended for clinical diagnosis or medical decision-making.*
