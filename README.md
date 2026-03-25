# 🏥 Hospital Data Analysis — SQL Project

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Status](https://img.shields.io/badge/Status-Complete-brightgreen?style=for-the-badge)

A structured SQL project that performs end-to-end data analysis on hospital operational data using **PostgreSQL**. The project covers database creation, schema design, data ingestion, and 10 analytical queries to extract meaningful business insights.

---

## 📁 Project Structure

```
Hospital-Data-Analysis/
│
├── SQL Query Assignment    
├── Hospital_Data.csv           
├── SQL_Query.sql                
├── Hospital SQL Documentation    
└── README.md                  
```

---

## 🗄️ Database Schema

**Database:** `Hospital`  
**Table:** `hospital_data`

| Column | Data Type | Description |
|---|---|---|
| `Hospital_Name` | VARCHAR(100) | Name of the hospital |
| `Location` | VARCHAR(100) | City / region of the hospital |
| `Department` | VARCHAR(50) | Medical department |
| `Doctors_Count` | INT | Number of doctors in the record |
| `Patients_Count` | INT | Number of patients in the record |
| `Admission_Date` | DATE | Patient admission date |
| `Discharge_Date` | DATE | Patient discharge date |
| `Medical_Expenses` | NUMERIC(10,2) | Total medical expenses (in currency units) |

---

## ⚙️ Setup Instructions

### Prerequisites
- [PostgreSQL](https://www.postgresql.org/download/) installed and running
- A PostgreSQL client (pgAdmin, psql CLI, or DBeaver)

### Steps

**1. Clone the repository**
```bash
git clone https://github.com/insights-by-sandip/Hospital-Data-Analysis.git
cd Hospital-Data-Analysis
```

**2. Open your PostgreSQL client and run the setup queries**
```sql
-- Create the database
CREATE DATABASE Hospital;

-- Connect to the database, then create the table
CREATE TABLE Hospital_Data(
    Hospital_Name    VARCHAR(100),
    Location         VARCHAR(100),
    Department       VARCHAR(50),
    Doctors_Count    INT,
    Patients_Count   INT,
    Admission_Date   DATE,
    Discharge_Date   DATE,
    Medical_Expenses NUMERIC(10,2)
);
```

**3. Import the CSV data**
```sql
COPY hospital_data(Hospital_Name, Location, Department, Doctors_Count,
                   Patients_Count, Admission_Date, Discharge_Date, Medical_Expenses)
FROM 'your/path/to/Hospital_Data.csv'
CSV HEADER;
```
> ⚠️ Replace `'your/path/to/Hospital_Data.csv'` with the absolute path on your local machine.

---

## 📊 Analytical Queries

### 1. Total Number of Patients
> Find the total count of patients across all hospitals.
```sql
SELECT SUM(patients_count) AS Total_Patients 
FROM hospital_data;
```

---

### 2. Average Doctors Count
> Retrieve the average number of doctors available across all records.
```sql
SELECT CAST(AVG(doctors_count) AS INT) AS Average_Doctors_Count
FROM hospital_data;
```

---

### 3. Top 3 Departments by Patient Volume
> Find the three departments with the highest number of patients.
```sql
SELECT department, SUM(patients_count) AS Total_Patients
FROM hospital_data
GROUP BY department
ORDER BY Total_Patients DESC
LIMIT 3;
```

---

### 4. Hospital with Highest Medical Expenses
> Identify the hospital with the greatest total medical expenses.
```sql
SELECT hospital_name, SUM(medical_expenses) AS Total_Medical_Expense
FROM hospital_data
GROUP BY hospital_name
ORDER BY Total_Medical_Expense DESC
LIMIT 1;
```

---

### 5. Average Medical Expenses Per Hospital
> Calculate the average medical expenses for each hospital.
```sql
SELECT hospital_name, AVG(medical_expenses) AS Average_Medical_Expense
FROM hospital_data
GROUP BY hospital_name;
```

---

### 6. Hospital & Location with Longest Patient Stay
> Find the hospital where patients stayed the longest (in days).
```sql
SELECT hospital_name, location, (discharge_date - admission_date) AS Admitted_Days
FROM hospital_data
ORDER BY Admitted_Days DESC
LIMIT 1;
```

---

### 7. Total Patients Treated Per City
> Count the total number of patients treated in each city.
```sql
SELECT location, SUM(patients_count) AS Total_Patients
FROM hospital_data
GROUP BY location;
```

---

### 8. Average Patient Stay Per Department
> Calculate the average number of days patients spend in each department.
```sql
SELECT Department, CAST(AVG(discharge_date - admission_date) AS INT) AS Average_Admitted_Days
FROM hospital_data
GROUP BY Department;
```

---

### 9. Department with Fewest Patients
> Identify the department with the lowest total patient count.
```sql
SELECT Department, SUM(patients_count) AS Total_Patients
FROM hospital_data
GROUP BY Department
ORDER BY Total_Patients ASC
LIMIT 1;
```

---

### 10. Monthly Medical Expenses Report
> Generate a monthly breakdown of total medical expenses in chronological order.
```sql
SELECT TO_CHAR(discharge_date, 'Month') AS Month, SUM(medical_expenses)
FROM hospital_data
GROUP BY Month
ORDER BY MIN(discharge_date) ASC;
```

---

## 💡 Key SQL Concepts Used

| Concept | Queries |
|---|---|
| Aggregate Functions (`SUM`, `AVG`) | 1, 2, 3, 4, 5, 7, 8, 9, 10 |
| `GROUP BY` | 3, 4, 5, 7, 8, 9, 10 |
| `ORDER BY` + `LIMIT` | 3, 4, 6, 9 |
| Date Arithmetic | 6, 8 |
| `CAST()` for type conversion | 2, 8 |
| `TO_CHAR()` for date formatting | 10 |
| Bulk data import (`COPY`) | Setup |

---

## 👤 Author

**Sandip Kundu** — Data Analytics Enthusiast  
Feel free to fork, star ⭐, and raise issues or suggestions!

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).
