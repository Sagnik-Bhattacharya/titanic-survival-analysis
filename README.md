# Titanic Survival Analysis

## Overview

This project is a complete end-to-end data analysis of the Titanic passenger dataset. The objective is to identify demographic and socio-economic factors that influenced passenger survival during the Titanic disaster using structured, production-grade analytics practices.

The project demonstrates practical usage of **Python for data preparation**, **MySQL for analytical querying**, and **Excel for executive-level dashboarding**, supported by professional reporting in **LaTeX**.

---

## Business Objective

To analyze historical passenger data and answer key analytical questions such as:

- Which demographic groups had higher survival probabilities?
- How did passenger class and economic status influence survival?
- Did age, family structure, and embarkation port affect survival outcomes?

---

## Dataset Attribution

**Dataset Name:** Titanic Dataset
**Author:** Yasser H
**Platform:** Kaggle
**Link:** [https://www.kaggle.com/datasets/yasserh/titanic-dataset](https://www.kaggle.com/datasets/yasserh/titanic-dataset)

The dataset is publicly available on Kaggle and is used in this project strictly for **educational and analytical purposes** in accordance with Kaggle’s platform terms.

---

## Dataset Description

The dataset contains passenger-level records with the following attributes:

- PassengerId
- Survived (0 = No, 1 = Yes)
- Pclass (Passenger Class)
- Name
- Sex
- Age
- SibSp (Siblings / Spouses aboard)
- Parch (Parents / Children aboard)
- Ticket
- Fare
- Cabin
- Embarked (Port of Embarkation)

---

## Tools & Technologies

- **Python** (Pandas, NumPy) — data cleaning and feature engineering
- **MySQL** — schema design and analytical queries
- **Microsoft Excel** — interactive dashboard and KPI visualization
- **LaTeX** — executive summary and analytical report

---

## Project Workflow

1. **Data Cleaning (Python)**

   - Handled missing values using median and mode imputation
   - Engineered new features such as age groups and family size
   - Standardized data types for database ingestion

2. **Database Design & SQL Analysis (MySQL)**

   - Designed a normalized schema
   - Loaded cleaned data into MySQL
   - Performed analytical queries to calculate survival metrics

3. **Exploratory & Analytical Queries**

   - Survival rate by gender
   - Survival rate by passenger class
   - Survival patterns by age group
   - Impact of fare and family structure
   - Survival differences by embarkation port

4. **Visualization & Dashboarding (Excel)**

   - Created KPI cards for overall survival metrics
   - Built interactive pivot charts
   - Added slicers for dynamic filtering

5. **Reporting (LaTeX)**

   - One-page executive summary
   - Full analytical report with visual evidence

---

## Key Insights

- Female passengers had significantly higher survival rates than males
- First-class passengers were substantially more likely to survive
- Children showed higher survival probabilities compared to adults
- Passengers traveling alone had lower survival rates
- Higher ticket fares correlated positively with survival outcomes

---

## Project Structure

```
titanic-survival-analysis/
│
├── sql/
│   └── titanic_analysis.sql
│
├── python/
│   └── data_cleaning.ipynb
│   └── exploratory_analysis.ipynb
│
├── data/
│   └── raw/
│       └── Titanic-Dataset.csv
│   └── cleaned/
│       └── titanic_cleaned.csv
|
├── excel/
│   └── Titanic_Survival_Analysis_Executive_Dashboard.xlsx
|
├── presentations/
│   └── Titanic_Survival_Analysis.pptx
├── assets/
│   ├── excel_dashboard_overview.png
│   ├── survival_by_age_group.png
│   ├── survival_by_class.png
│   ├── survival_by_family_status.png
│   └── survival_by_gender.png
│
├── report/
│   ├── executive_summary.tex
│   ├── executive_summary.pdf
│   └── titanic_analysis_report.tex
│   └── titanic_analysis_report.pdf
│
├── README.md
│
└── requirements.txt
```

---

## Dashboard Preview

The Excel dashboard enables interactive exploration of survival trends using slicers and KPI indicators.

![Titanic Survival Excel Dashboard](assets/excel_dashboard_overview.png)

---

## Limitations

- The dataset is historical and observational, limiting causal inference
- Cabin data contains significant missing values
- No time-based evacuation data is available

---

## Author

**Sagnik Bhattacharya**

Data Analyst Portfolio Project

---

## License & Usage

This project is intended for **educational and portfolio demonstration purposes only**.
The dataset remains the intellectual property of its original author and Kaggle.
