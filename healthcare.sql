create database hospital_db;
use hospital_db;

create Table patients(
patient_id  varchar (10) primary key,
name varchar(30),
age int,
gender varchar (10),
blood_type VARCHAR(5),
city VARCHAR(50)
);

CREATE TABLE admissions (
    admission_id VARCHAR(10) PRIMARY KEY,
    patient_id VARCHAR(10),
    admit_date DATE,
    discharge_date DATE,
    department VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

CREATE TABLE diagnoses (
    diagnosis_id VARCHAR(10) PRIMARY KEY,
    admission_id VARCHAR(10),
    disease VARCHAR(100),
    severity VARCHAR(20),
    FOREIGN KEY (admission_id) REFERENCES admissions(admission_id)
);

CREATE TABLE billing (
    bill_id VARCHAR(10) PRIMARY KEY,
    admission_id VARCHAR(10),
    total_amount INT,
    insurance_covered FLOAT,
    paid_status VARCHAR(20),
    FOREIGN KEY (admission_id) REFERENCES admissions(admission_id)
);

USE hospital_db;

LOAD DATA LOCAL INFILE 'C:/Users/jangi/Desktop/HealthCare_SQL/patients.csv'
INTO TABLE patients
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/Users/jangi/Desktop/HealthCare_SQL/admissions.csv'
INTO TABLE admissions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/Users/jangi/Desktop/HealthCare_SQL/diagnoses.csv'
INTO TABLE diagnoses
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/Users/jangi/Desktop/HealthCare_SQL/billing.csv'
INTO TABLE billing
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


SELECT COUNT(*) FROM patients;    -- should show 500
SELECT COUNT(*) FROM admissions;  -- should show 800
SELECT COUNT(*) FROM diagnoses;   -- should show 800
SELECT COUNT(*) FROM billing; -- should show 800


-- Q1 — Average stay days by department

SELECT department, 
       ROUND(AVG(DATEDIFF(discharge_date, admit_date)), 2) AS avg_stay_days
FROM admissions 
GROUP BY department 
ORDER BY avg_stay_days DESC;


-- Q1 —  Top 5 most common diseases

SELECT disease, 
COUNT(*) AS total_cases
FROM diagnoses 
GROUP BY disease 
ORDER BY total_cases DESC 
LIMIT 5;

-- Q3 — Revenue by department (with insurance %)


SELECT a.department,
       SUM(b.total_amount) AS total_revenue,
       ROUND(AVG(b.insurance_covered * 100.0 / b.total_amount), 2) AS avg_insurance_pct
FROM admissions a 
JOIN billing b ON a.admission_id = b.admission_id
GROUP BY a.department
ORDER BY total_revenue DESC;

-- Q4 — Readmitted patients (visited more than once)


SELECT p.patient_id, p.name, p.age, p.city, COUNT(*) AS total_visits
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
GROUP BY p.patient_id
HAVING total_visits > 1
ORDER BY total_visits DESC
LIMIT 10;

-- Q5 — Monthly admission trend


SELECT DATE_FORMAT(admit_date, '%Y-%m') AS month, 
       COUNT(*) AS total_admissions
FROM admissions 
GROUP BY month 
ORDER BY month;

-- Q6 — Severity wise count per department


SELECT a.department, d.severity, COUNT(*) AS count
FROM admissions a
JOIN diagnoses d ON a.admission_id = d.admission_id
GROUP BY a.department, d.severity
ORDER BY a.department, count DESC;

-- Q7 — Top unpaid bills with patient details (3-table JOIN)


SELECT p.name, p.age, p.city, a.department, 
       b.total_amount, b.paid_status
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
JOIN billing b ON a.admission_id = b.admission_id
WHERE b.paid_status = 'Pending'
ORDER BY b.total_amount DESC
LIMIT 10;

-- Q8 — Gender wise admissions per department


SELECT a.department, p.gender, COUNT(*) AS admissions
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
GROUP BY a.department, p.gender
ORDER BY a.department;

-- Q9 — Average billing by disease severity


SELECT d.severity,
       ROUND(AVG(b.total_amount), 2) AS avg_bill,
       ROUND(AVG(b.insurance_covered), 2) AS avg_insurance
FROM diagnoses d
JOIN billing b ON d.admission_id = b.admission_id
GROUP BY d.severity
ORDER BY avg_bill DESC;

-- Q10 — City wise patients and revenue (3-table JOIN)


SELECT p.city, 
       COUNT(DISTINCT p.patient_id) AS total_patients,
       SUM(b.total_amount) AS total_revenue
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
JOIN billing b ON a.admission_id = b.admission_id
GROUP BY p.city
ORDER BY total_revenue DESC;