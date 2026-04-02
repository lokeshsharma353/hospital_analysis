# 🏥 Hospital Patient Data Analysis & Readmission Risk

A complete end-to-end data analysis project using SQL, Python, and Machine Learning on hospital patient data.

![Python](https://img.shields.io/badge/Python-3.10-blue) ![MySQL](https://img.shields.io/badge/MySQL-8.0-orange) ![Pandas](https://img.shields.io/badge/Pandas-2.0-green) ![Seaborn](https://img.shields.io/badge/Seaborn-0.12-teal) ![ScikitLearn](https://img.shields.io/badge/ScikitLearn-1.3-red)

---

## 📌 Project Overview

This project analyzes hospital patient records to find patterns in admissions, diseases, billing, and predicts readmission risk using Logistic Regression.

**Dataset:** Self-generated realistic dataset with Indian hospital context
- 500 patients across 10 cities
- 800 hospital admissions over 2 years
- 7 departments, 28 diseases, 4 severity levels

---

## 🗄️ Database Schema

```
patients ──────────── admissions ──────────── diagnoses
(500 rows)            (800 rows)              (800 rows)
patient_id (PK)       admission_id (PK)       diagnosis_id (PK)
name                  patient_id (FK)  ──────▶ admission_id (FK)
age                   admit_date              disease
gender                discharge_date          severity
blood_type            department
city                       │
                           └──────────────── billing
                                            (800 rows)
                                            bill_id (PK)
                                            admission_id (FK)
                                            total_amount
                                            insurance_covered
                                            paid_status
```

---

## 📊 SQL Queries (10 Queries with JOINs)

| # | Query | Concepts Used |
|---|-------|--------------|
| Q1 | Avg stay days by department | AVG, DATEDIFF, GROUP BY |
| Q2 | Top 5 most common diseases | COUNT, ORDER BY, LIMIT |
| Q3 | Revenue by department with insurance % | JOIN, SUM, AVG |
| Q4 | Readmitted patients | JOIN, HAVING, COUNT |
| Q5 | Monthly admission trend | DATE_FORMAT, GROUP BY |
| Q6 | Severity per department | JOIN, GROUP BY two columns |
| Q7 | Unpaid bills with patient details | 3-table JOIN, WHERE |
| Q8 | Gender wise admissions | JOIN, GROUP BY gender |
| Q9 | Avg billing by severity | JOIN, AVG, GROUP BY |
| Q10 | City wise revenue | 3-table JOIN, COUNT DISTINCT |

---

## 📈 Visualizations

| Chart | Type | Insight |
|-------|------|---------|
| Age Distribution | Histplot + KDE | Most patients are 20-70 years old |
| Avg Stay by Dept | Barplot | Neurology has longest stays |
| Top 10 Diseases | Horizontal Bar | Breast Cancer is most common |
| Monthly Trend | Line Chart | Admissions stay consistent year-round |
| Revenue vs Insurance | Dual Axis | Emergency earns highest revenue |
| Gender Wise Admissions | Grouped Bar | Females admitted more in most depts |
| Billing by Severity | Boxplot | Critical severity bills vary widely |
| Severity Heatmap | Heatmap | Oncology has most Moderate cases |
| Confusion Matrix | Heatmap | ML model performance |

---

## 🤖 Machine Learning

**Model:** Logistic Regression
**Target:** Predict if a patient will be readmitted (Yes/No)

**Features used:**
- Age
- Severity (encoded)
- Total billing amount
- Insurance covered

**Steps:**
1. Merged all 4 tables using Pandas
2. Created target column — readmitted if visited more than once
3. Encoded categorical columns using LabelEncoder
4. Split data 80/20 train/test
5. Trained Logistic Regression model
6. Evaluated using accuracy score and confusion matrix

---

## 🛠️ Tech Stack

- **Database:** MySQL 8.0
- **Language:** Python 3.10
- **Libraries:** Pandas, NumPy, Matplotlib, Seaborn, Scikit-Learn
- **Connector:** mysql-connector-python
- **IDE:** Jupyter Notebook

---

## 📂 Project Structure

```
hospital-analysis/
├── hospital_analysis.ipynb   ← Main Jupyter Notebook
├── hospital.db               ← SQLite version of database
├── patients.csv              ← 500 patients
├── admissions.csv            ← 800 admissions
├── diagnoses.csv             ← 800 diagnoses
├── billing.csv               ← 800 billing records
├── viz_01_age_distribution.png
├── viz_02_avg_stay.png
├── viz_03_top_diseases.png
├── viz_04_monthly_trend.png
├── viz_05_revenue_insurance.png
├── viz_06_gender_dept.png
├── viz_07_billing_severity.png
├── viz_08_heatmap.png
├── viz_09_confusion_matrix.png
└── README.md
```

---

## ▶️ How to Run

```bash
# 1. Clone the repo
git clone https://github.com/YOUR_USERNAME/hospital-analysis.git
cd hospital-analysis

# 2. Install libraries
pip install pandas numpy matplotlib seaborn scikit-learn jupyter mysql-connector-python

# 3. Setup MySQL
# Create database hospital_db and load the 4 CSV files

# 4. Open notebook
jupyter notebook hospital_analysis.ipynb

# 5. Update your MySQL password in Cell 2, then Run All Cells
```

---

## 💡 Key Insights

- Neurology has the longest average patient stay at **11.7 days**
- **Emergency department** generates the highest total revenue
- **Breast Cancer** is the most frequently diagnosed condition
- Around **60% of patients** were admitted more than once
- Female patients had higher admission rates across all departments

---

## 👤 Author

**Lokesh Sharma**
B.Tech Computer Science Engineering — MDU Rohtak (2022–2026)
[LinkedIn](https://linkedin.com/in/lokesh-sharma) | lokeshsharma353.india@gmail.com

