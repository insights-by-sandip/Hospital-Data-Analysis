-- Creating the Database
CREATE DATABASE Hospital;

-- Creating the Table
CREATE TABLE Hospital_Data(
	Hospital_Name VARCHAR(100),
	Location VARCHAR(100),
	Department VARCHAR(50),
	Doctors_Count INT,
	Patients_Count INT,
	Admission_Date DATE,
	Discharge_Date DATE,
	Medical_Expenses NUMERIC(10,2)
);

-- Copy the Data from CSV File
COPY hospital_data(Hospital_Name,Location,Department,Doctors_Count,Patients_Count,Admission_Date,Discharge_Date,Medical_Expenses)
FROM 'C:\Users\sandi\Desktop\Data Analytics\PostgreSQL\Hospital Data Analysis\Hospital_Data.csv'
CSV HEADER;

--------------------------------------------
-- Solving Assignment Questions
--------------------------------------------

-- Write an SQL query to find the total number of patients across all hospitals
SELECT SUM(patients_count) AS Total_Patients 
FROM hospital_data;

-- Retrieve the average count of doctors available in each hospital. 
SELECT CAST(AVG(doctors_count) AS INT) AS Average_Doctors_Count
FROM hospital_data;

-- Find the top 3 hospital departments that have the highest number of patients. 
SELECT department, SUM(patients_count) AS Total_Patients
FROM hospital_data
GROUP BY department
ORDER BY Total_Patients DESC
LIMIT 3;

-- Identify the hospital that recorded the highest medical expenses. 
SELECT hospital_name, SUM(medical_expenses) AS Total_Medical_Expense
FROM hospital_data
GROUP BY hospital_name
ORDER BY Total_Medical_Expense DESC
LIMIT 1;

-- Calculate the average medical expenses per day for each hospital. 
SELECT hospital_name, AVG(medical_expenses) AS Average_Medical_Expense
FROM hospital_data
GROUP BY hospital_name;

-- Find the Hospital Name and Location with the longest stay of Patients.
SELECT hospital_name, location, (discharge_date - admission_date) AS Admitted_Days
FROM hospital_data
ORDER BY Admitted_Days DESC
LIMIT 1;

-- Count the total number of patients treated in each city. 
SELECT location, SUM(patients_count) AS Total_Patients
FROM hospital_data
GROUP BY location;

-- Calculate the average number of days patients spend in each department. 
SELECT Department, CAST(AVG(discharge_date - admission_date) AS INT) AS Average_Admitted_Days
FROM hospital_data
GROUP BY Department;

-- Find the department with the least number of patients. 
SELECT Department, SUM(patients_count) AS Total_Patients
FROM hospital_data
GROUP BY Department
ORDER BY Total_Patients ASC
LIMIT 1;

-- Monthly Medical Expenses Report
SELECT TO_CHAR(discharge_date, 'Month') AS Month, SUM(medical_expenses)
FROM hospital_data
GROUP BY Month
ORDER BY MIN(discharge_date) ASC;
