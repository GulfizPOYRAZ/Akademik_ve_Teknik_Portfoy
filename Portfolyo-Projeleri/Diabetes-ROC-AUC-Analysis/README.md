# Diabetes Prediction: Statistical Model Performance Evaluation

**Author:** Gülfiz Poyraz  
**Project type:** Independent portfolio project | Health Data Analytics \& Biostatistics

## Overview

This project compares two logistic regression models for classification of the recorded diabetes label using the publicly listed Kaggle Diabetes Prediction Dataset. It demonstrates statistical analysis planning, data quality assessment, leakage-aware internal validation, diagnostic performance metrics, subgroup analysis and reproducible reporting. It is not an independently validated clinical diagnostic tool.

* **Model A:** Eight input variables, including HbA1c and blood glucose measurements.
* **Model B:** Six input variables, excluding both laboratory measurements.

## Dataset and methods

Source: [Diabetes Prediction Dataset (Kaggle)](https://www.kaggle.com/datasets/iammustafatz/diabetes-prediction-dataset).

|Dataset stage|Records|
|-|-:|
|Original dataset|100,000|
|After removal of exact duplicate rows|96,146|
|Training|58,760|
|Validation|18,372|
|Test|19,014|

The analysis uses a stratified group split based on shared input profiles (not verified patient identifiers), training-only preprocessing, logistic regression, and validation-based Youden J threshold selection. Both models are evaluated on the same test set at locked thresholds. AUC uncertainty and the paired AUC difference are estimated using 2,000 grouped bootstrap replicates. Sensitivity and specificity are reported with Wilson intervals and complementary grouped bootstrap intervals. Exploratory subgroup analysis covers age and gender, with six descriptive gap metrics; BMI sensitivity analyses assess repeated BMI values and training-derived IQR outliers without retraining.

## Selected results (internal test set)

|Metric|Model A|Model B|
|-|-:|-:|
|ROC-AUC|0.9613|0.8255|
|ROC-AUC, 95% grouped bootstrap CI|0.9571–0.9653|0.8153–0.8351|
|Average precision|0.8219|0.3071|
|Sensitivity|90.48%|85.08%|
|Specificity|86.34%|65.55%|
|Precision (PPV)|39.44%|19.54%|
|Balanced accuracy|88.41%|75.31%|

Paired ROC-AUC difference (A minus B): **0.1358** (95% CI 0.1268–0.1452). Model A retains its AUC advantage across the examined BMI scenarios. In the age 65+ subgroup, Model B has 99.74% sensitivity but only 3.43% specificity; this illustrates why aggregate performance alone is insufficient.

## Public release files

|File|Purpose|
|-|-|
|`Diabetes\\\_Prediction\\\_ROC\\\_AUC\\\_Analysis\\\_EN\\\_PUBLIC.ipynb`|Analysis code with outputs removed and local-only execution paths|
|`Diabetes\\\_Analysis\\\_Results\\\_EN\\\_PUBLIC.xlsx`|25 worksheets of selected aggregate historical results and methodological documentation|
|`requirements.txt`|Python dependencies and recorded versions|
|`.gitignore`|Excludes locally generated private files and source data from Git|

## Data access and publication policy

The [Kaggle dataset card](https://www.kaggle.com/datasets/iammustafatz/diabetes-prediction-dataset) states **“Data files © Original Authors.”** Express redistribution permission has not been established. The source data, cleaned records, split assignments, individual predictions and original serialized model are not distributed. The public workbook omits detailed curve coordinates, bootstrap draws, sparse subgroup categories and subgroup-level record and confusion counts. Its results are selected aggregates, not a certification of anonymization. Source data rights remain with the original rights holders; no license is granted for their data by this repository.

## Local reproduction

1. Obtain the CSV separately from Kaggle, subject to its applicable terms. Place it in the notebook working directory as `diabetes\\\_prediction\\\_dataset.csv`. Never commit it to Git.
2. Install the dependencies: `pip install -r requirements.txt`. Open the public notebook in Jupyter or Colab. If using Colab, upload the CSV only to your private runtime, not to a public notebook or repository.
3. Run the cells in order. Cell 1 verifies the historical input SHA-256 and creates a unique `.private\\\_runs/run\\\_\\\*` directory. All generated detailed outputs, including the workbook with record-level data and the newly serialized local model, remain in this directory. Do not publish these files or commit executed notebook outputs.
4. Cell 24 locks the locally trained models before test evaluation. It checks whether the new serialized bytes match the historical hash, but does not require the original private model file. A different hash does not prove reproduction of the historical artifact; investigate version or input differences before claiming replication. Only load trusted locally generated Joblib files.
5. Compare your results with the provided historical aggregate workbook and review all assertions. The public notebook was syntax- and structure-checked, not executed end-to-end in a fresh environment. Only pandas and scikit-learn versions were recorded; the requirements are not a complete environment lock.

Expected SHA-256 of the original CSV: `f233fc470e904201f35310d061cb46ca0a6bc7ca5c3e428b769fb4f87f69929b`.

Historical model package SHA-256 (reference only; package not distributed): `e3c4e4d582724fa08befa11ee4f47aee73315d8bdc2d511155f29525530c478f`.

## Quality assurance and limitations

The completed project recorded 4/4 successful integrity checks, 12/12 same-environment locked-model prediction checks, and successful detailed content comparisons for 33 of 56 workbook sheets. Six SAP method extensions and one numerical boundary correction were documented separately. These are recorded project checks, not an independent audit or a fresh end-to-end reproduction in another environment.

The source label's provenance is uncertain; the two laboratory variables may be involved in label creation. There are no verified patient IDs, independent external validation, or sponsor blinding. Exploratory subgroup findings are not causal evidence of discrimination; some groups have insufficient observations. No multiplicity correction was applied to subgroup intervals. Results are conditional on the dataset, models and evaluation design, and do not establish clinical utility or prospective diabetes risk prediction.

## Skills demonstrated

Python, pandas, scikit-learn, logistic regression, ROC-AUC, precision–recall analysis, grouped and paired bootstrap, Wilson score intervals, Youden J, subgroup performance assessment, sensitivity analysis, SHA-256 integrity checks, Excel reporting, statistical analysis plans and scientific documentation.

