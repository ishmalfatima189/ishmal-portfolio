# Healthcare Data Quality and Statistics

An R-based coursework project for Data Science Fundamentals. It covers dataset exploration, descriptive statistics, data cleaning, preprocessing, transformation, visualization, and an introductory machine-learning comparison.

> **Dataset safety and scope:** The dataset is synthetic and intended only for educational practice. It is not real patient data and must not be used for medical decisions.

## Project objectives

- Inspect a healthcare-style dataset and understand its variables.
- Explore numerical and categorical data.
- Calculate descriptive statistics.
- Detect and handle missing values, duplicate records, inconsistent labels, and invalid values.
- Prepare data for analysis and introductory classification.
- Build and compare two classification models.
- Communicate results with metrics and visualizations.

## Dataset

The run used 123 rows and 8 columns before cleaning. Three exact duplicate rows were removed, leaving 120 records.

| Variable | Description |
|---|---|
| PatientID | Unique record identifier |
| Age | Age in years |
| Gender | Gender category |
| BloodPressure | Recorded blood pressure |
| CholesterolLevel | Recorded cholesterol level |
| HospitalStayDays | Length of hospital stay |
| ReadmissionStatus | Readmission class |
| Diagnosis | Diagnosis category |

## Workflow

1. **Exploration:** dimensions, structure, summaries, and frequency tables.
2. **Descriptive statistics:** mean, median, mode, range, variance, and standard deviation.
3. **Cleaning:** duplicate removal, readmission-label standardization, invalid-value checks, and median imputation for numeric missing values.
4. **Preprocessing:** categorical variables converted to factors.
5. **Transformation:** z-scores, a combined practice risk score, and age groups.
6. **Visualization:** age distribution, age vs. hospital stay, cholesterol by readmission status, and diagnosis counts.
7. **Machine learning:** Logistic Regression and Decision Tree classifiers for the binary target `ReadmissionStatus`.
8. **Evaluation:** confusion matrices, accuracy, precision, recall, F1-score, and model comparison.

## Machine-learning run results

The recorded run used 95 training rows and 25 testing rows. The test split contained 18 `No` and 7 `Yes` cases.

| Metric | Logistic Regression | Decision Tree |
|---|---:|---:|
| Accuracy | 0.680 | 0.680 |
| Precision | 0.000 | 0.333 |
| Recall | 0.000 | 0.143 |
| F1-score | 0.000 | 0.200 |

Confusion matrices (rows = actual class; columns = predicted class):

**Logistic Regression**

| Actual / Predicted | No | Yes |
|---|---:|---:|
| No | 17 | 1 |
| Yes | 7 | 0 |

**Decision Tree**

| Actual / Predicted | No | Yes |
|---|---:|---:|
| No | 16 | 2 |
| Yes | 6 | 1 |

Both models achieved 68% accuracy on this test split. The Decision Tree had non-zero precision, recall, and F1-score for the positive `Yes` class, while Logistic Regression did not correctly identify any positive test cases. Accuracy alone therefore does not describe the models' performance adequately.

See [recorded results and interpretation](RESULTS.md).

## Important limitations

- The dataset is small and synthetically generated.
- The project data generator randomly assigns readmission labels, so meaningful predictive patterns may be weak or absent.
- The test set contains only 25 records, so the reported metrics can change substantially with a different split.
- In the current executed script, numeric median imputation is performed before the train/test split. This allows information from the full dataset to influence preprocessing; a future improved version should estimate imputation values on the training set only and apply them to the test set.
- These models are coursework demonstrations, not clinical tools.

## Repository files

- `R/healthcare_data_quality_analysis.R` — exploration, cleaning, statistics, transformation, visualizations, and ML workflow.
- `R/generate_synthetic_healthcare_data.R` — synthetic data generator.
- `RESULTS.md` — recorded model metrics and interpretation.

## How to run

1. Install R and (optionally) RStudio.
2. Install the required packages when prompted: `dplyr` and `rpart`.
3. Run `R/generate_synthetic_healthcare_data.R` to generate the CSV.
4. Run `R/healthcare_data_quality_analysis.R` and select `healthcare_data.csv` when prompted.

## Course context

Data Science Fundamentals — BS Data Science, COMSATS University Islamabad.
