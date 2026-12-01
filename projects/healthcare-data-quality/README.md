# Healthcare Data Quality and Statistics

A beginner-level data science project completed in R for the Data Science Fundamentals course. The project demonstrates how to inspect, clean, preprocess, transform, summarize, and visualize a healthcare-style dataset.

> **Important:** The dataset is synthetic and generated for educational practice. It does not contain real patient records and must not be used for medical decisions.

## Project objectives

- Understand the structure and variables in a healthcare dataset.
- Explore numerical and categorical variables.
- Calculate descriptive statistics.
- Identify missing values, duplicate rows, inconsistent labels, and invalid entries.
- Prepare a cleaned dataset for analysis.
- Create transformed variables and visualizations.

## Dataset

The generator creates 120 records with 8 columns, then appends 3 duplicate rows, giving 123 rows before cleaning.

| Variable | Description |
|---|---|
| PatientID | Record identifier |
| Age | Patient age in years |
| Gender | Gender category |
| BloodPressure | Recorded blood pressure value |
| CholesterolLevel | Recorded cholesterol value |
| HospitalStayDays | Length of hospital stay |
| ReadmissionStatus | Readmission category |
| Diagnosis | Diagnosis category |

## Methods used

1. **Exploration:** `head()`, `str()`, `dim()`, `summary()`, and `table()`.
2. **Statistics:** mean, median, mode, range, variance, and standard deviation.
3. **Cleaning:** exact duplicate removal, category standardization, invalid-value checks, and median imputation for numeric missing values.
4. **Preprocessing:** numeric type conversion and categorical factors.
5. **Transformation:** z-score standardization for blood pressure and cholesterol, a combined practice score, and age groups.
6. **Visualization:** age histogram, age vs. hospital stay scatter plot, cholesterol by readmission boxplot, and diagnosis frequency bar chart.

## Repository files

- `R/healthcare_data_quality_analysis.R` — main exploration, cleaning, statistics, transformation, and visualization script.
- `R/generate_synthetic_healthcare_data.R` — reproducible synthetic dataset generator.

## How to run

1. Install R and (optionally) RStudio.
2. Install the required package once: `install.packages("dplyr")`.
3. Run `R/generate_synthetic_healthcare_data.R` to create `healthcare_data.csv` in the working directory.
4. Run `R/healthcare_data_quality_analysis.R` and select the generated CSV when the file picker opens.

## Limitations

- The dataset is synthetic and small.
- The validity thresholds are educational assumptions, not clinical standards.
- Median imputation can change the distribution of the variables.
- The generated data cannot support medical conclusions or real-world clinical predictions.

## Machine learning extension

The course final-project brief asks for at least two suitable machine-learning approaches, evaluation, comparison, and ML visualizations. The final ML source script and verified model metrics are not included in this repository version yet; they should be added after the actual final R implementation is available. No model performance is claimed here.

## Course context

Data Science Fundamentals — BS Data Science, COMSATS University Islamabad.

