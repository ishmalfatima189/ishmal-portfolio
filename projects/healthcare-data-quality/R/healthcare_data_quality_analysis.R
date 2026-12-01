# 1. LOAD AND UNDERSTAND
library(dplyr)

healthcare_df <- read.csv(
  file.choose(),
  stringsAsFactors = FALSE
)

cat("========================================\n")
cat("PROJECT: Healthcare Data Quality and Statistics\n")
cat("COURSE: Data Science Fundamentals\n")
cat("========================================\n")

required_columns <- c(
  "PatientID", "Age", "Gender", "BloodPressure",
  "CholesterolLevel", "HospitalStayDays",
  "ReadmissionStatus", "Diagnosis"
)

missing_columns <- setdiff(required_columns, names(healthcare_df))
if (length(missing_columns) > 0) {
  stop(paste("Missing columns:",
             paste(missing_columns, collapse = ", ")))
}

numeric_columns <- c(
  "PatientID", "Age", "BloodPressure",
  "CholesterolLevel", "HospitalStayDays"
)

healthcare_df[numeric_columns] <- lapply(
  healthcare_df[numeric_columns],
  function(x) as.numeric(as.character(x))
)

cat("\n========== DATASET INFORMATION ==========\n")
cat("Total Rows:", nrow(healthcare_df), "\n")
cat("Total Columns:", ncol(healthcare_df), "\n")
print(dim(healthcare_df))
str(healthcare_df)
print(head(healthcare_df))
print(summary(healthcare_df))

variable_info <- data.frame(
  Variable = required_columns,
  Meaning = c(
    "Unique patient identification number",
    "Patient age in years",
    "Patient gender",
    "Recorded blood pressure value",
    "Recorded cholesterol level",
    "Hospital stay duration in days",
    "Readmission status",
    "Recorded diagnosis"
  ),
  DataType = sapply(
    healthcare_df[required_columns],
    function(x) class(x)[1]
  )
)
print(variable_info)

# 2. DATA EXPLORATION
cat("\n========== DATA EXPLORATION ==========\n")
print(table(healthcare_df$Gender, useNA = "ifany"))
print(table(healthcare_df$Diagnosis, useNA = "ifany"))
print(table(healthcare_df$ReadmissionStatus, useNA = "ifany"))
print(summary(healthcare_df$Age))
print(summary(healthcare_df$BloodPressure))
print(summary(healthcare_df$CholesterolLevel))
print(summary(healthcare_df$HospitalStayDays))

# 3. DESCRIPTIVE STATISTICS
get_mode <- function(x) {
  x <- x[!is.na(x)]
  if (length(x) == 0) {
    return(NA_real_)
  }
  values <- unique(x)
  values[which.max(tabulate(match(x, values)))]
}

desc_stats <- function(x) {
  x <- x[!is.na(x)]
  if (length(x) == 0) {
    return(c(
      Mean = NA_real_, Median = NA_real_,
      Mode = NA_real_, Range = NA_real_,
      Variance = NA_real_, SD = NA_real_
    ))
  }
  c(
    Mean = mean(x),
    Median = median(x),
    Mode = get_mode(x),
    Range = max(x) - min(x),
    Variance = if (length(x) > 1) var(x) else NA_real_,
    SD = if (length(x) > 1) sd(x) else NA_real_
  )
}

numerical_data <- list(
  Age = healthcare_df$Age,
  BloodPressure = healthcare_df$BloodPressure,
  CholesterolLevel = healthcare_df$CholesterolLevel,
  HospitalStayDays = healthcare_df$HospitalStayDays
)

cat("\n========== DESCRIPTIVE STATISTICS ==========\n")
raw_statistics <- round(sapply(numerical_data, desc_stats), 2)
print(raw_statistics)

# 4. DATA CLEANING
cat("\n========== DATA CLEANING ==========\n")
print(colSums(is.na(healthcare_df)))
cat("Exact duplicate rows found:", sum(duplicated(healthcare_df)), "\n")

healthcare_clean <- distinct(healthcare_df)

status_text <- toupper(
  trimws(as.character(healthcare_clean$ReadmissionStatus))
)

healthcare_clean$ReadmissionStatus <- case_when(
  is.na(status_text) | status_text == "" ~ "Unknown",
  status_text %in% c("Y", "YES", "1") ~ "Yes",
  status_text %in% c("N", "NO", "0") ~ "No",
  TRUE ~ "Unknown"
)

healthcare_clean$Gender <- trimws(as.character(healthcare_clean$Gender))
healthcare_clean$Diagnosis <- trimws(as.character(healthcare_clean$Diagnosis))

healthcare_clean$Gender[
  is.na(healthcare_clean$Gender) | healthcare_clean$Gender == ""
] <- "Unknown"

healthcare_clean$Diagnosis[
  is.na(healthcare_clean$Diagnosis) | healthcare_clean$Diagnosis == ""
] <- "Unknown"

healthcare_clean <- healthcare_clean %>%
  mutate(
    Age = ifelse(Age <= 0 | Age > 120, NA, Age),
    BloodPressure = ifelse(
      BloodPressure < 50 | BloodPressure > 250, NA, BloodPressure
    ),
    CholesterolLevel = ifelse(
      CholesterolLevel < 100 | CholesterolLevel > 400,
      NA, CholesterolLevel
    ),
    HospitalStayDays = ifelse(HospitalStayDays < 1, NA, HospitalStayDays)
  )

impute_median <- function(x) {
  if (all(is.na(x))) {
    return(x)
  }
  x[is.na(x)] <- median(x, na.rm = TRUE)
  x
}

healthcare_clean <- healthcare_clean %>%
  mutate(
    Age = impute_median(Age),
    BloodPressure = impute_median(BloodPressure),
    CholesterolLevel = impute_median(CholesterolLevel),
    HospitalStayDays = impute_median(HospitalStayDays)
  )

cat("\nMissing values after cleaning:\n")
print(colSums(is.na(healthcare_clean)))

# 5. DATA PREPROCESSING
healthcare_clean$Gender <- factor(healthcare_clean$Gender)
healthcare_clean$Diagnosis <- factor(healthcare_clean$Diagnosis)
healthcare_clean$ReadmissionStatus <- factor(
  healthcare_clean$ReadmissionStatus,
  levels = c("No", "Yes", "Unknown")
)

cat("\nData types after preprocessing:\n")
str(healthcare_clean)

# 6. DATA TRANSFORMATION
safe_zscore <- function(x) {
  if (all(is.na(x))) {
    return(x)
  }
  if (length(na.omit(x)) < 2 || sd(x, na.rm = TRUE) == 0) {
    return(rep(NA_real_, length(x)))
  }
  as.numeric(scale(x))
}

healthcare_transformed <- healthcare_clean %>%
  mutate(
    BP_z = safe_zscore(BloodPressure),
    Chol_z = safe_zscore(CholesterolLevel),
    RiskScore = round((BP_z + Chol_z) / 2, 3),
    AgeGroup = factor(
      case_when(
        Age < 35 ~ "Young Adult",
        Age >= 35 & Age < 60 ~ "Middle-Aged",
        Age >= 60 ~ "Senior",
        TRUE ~ NA_character_
      ),
      levels = c("Young Adult", "Middle-Aged", "Senior")
    )
  )

print(head(healthcare_transformed))
print(table(healthcare_transformed$AgeGroup, useNA = "ifany"))

# 7. DATA VISUALIZATION
hist(
  healthcare_transformed$Age,
  main = "Distribution of Patient Ages",
  xlab = "Age (Years)",
  ylab = "Frequency",
  col = "lightblue",
  border = "black"
)

plot(
  healthcare_transformed$Age,
  healthcare_transformed$HospitalStayDays,
  main = "Patient Age vs. Hospital Stay Duration",
  xlab = "Age (Years)",
  ylab = "Hospital Stay (Days)",
  col = "darkred",
  pch = 19
)

boxplot(
  CholesterolLevel ~ ReadmissionStatus,
  data = healthcare_transformed,
  main = "Cholesterol Levels by Readmission Status",
  xlab = "Readmission Status",
  ylab = "Cholesterol Level",
  col = "orange"
)

barplot(
  table(healthcare_transformed$Diagnosis),
  main = "Number of Patients by Diagnosis",
  xlab = "Diagnosis",
  ylab = "Number of Patients",
  col = "lightgreen",
  las = 2
)

# 8. RESULTS
cat("\n========== PROJECT RESULTS ==========\n")
cat("Original Rows:", nrow(healthcare_df), "\n")
cat("Rows After Duplicate Removal:", nrow(distinct(healthcare_df)), "\n")
cat("Final Cleaned Rows:", nrow(healthcare_clean), "\n")
cat("Columns in Cleaned Dataset:", ncol(healthcare_clean), "\n")

clean_numerical_data <- list(
  Age = healthcare_clean$Age,
  BloodPressure = healthcare_clean$BloodPressure,
  CholesterolLevel = healthcare_clean$CholesterolLevel,
  HospitalStayDays = healthcare_clean$HospitalStayDays
)

clean_statistics <- round(sapply(clean_numerical_data, desc_stats), 2)
print(clean_statistics)

cat("\nFinal Gender Counts:\n")
print(table(healthcare_clean$Gender, useNA = "ifany"))
cat("\nFinal Diagnosis Counts:\n")
print(table(healthcare_clean$Diagnosis, useNA = "ifany"))
cat("\nFinal Readmission Status Counts:\n")
print(table(healthcare_clean$ReadmissionStatus, useNA = "ifany"))
cat("\nFinal Age Group Counts:\n")
print(table(healthcare_transformed$AgeGroup, useNA = "ifany"))

cat("\nAverage Patient Age:",
    round(mean(healthcare_clean$Age, na.rm = TRUE), 2), "\n")
cat("Average Blood Pressure:",
    round(mean(healthcare_clean$BloodPressure, na.rm = TRUE), 2), "\n")
cat("Average Cholesterol Level:",
    round(mean(healthcare_clean$CholesterolLevel, na.rm = TRUE), 2), "\n")
cat("Average Hospital Stay:",
    round(mean(healthcare_clean$HospitalStayDays, na.rm = TRUE), 2), "\n")

cat("\nProject analysis completed.\n")
