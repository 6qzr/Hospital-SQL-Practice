-- Aggregation Practice

-- Basic Level


-- 1. Count total patients.
SELECT COUNT(*) AS Total_Patients From Patient;

-- 2. Count total doctors.
SELECT COUNT(*) AS Total_Doctors From Doctor;

-- 3. Count total appointments.
SELECT COUNT(*) AS Total_Appointments From Appointment;

-- 4. Find total billing amount.
SELECT SUM(Total_Amount) AS Total_Billing From Billing;

-- 5. Find average service price.
SELECT AVG(Unit_price) AS Average_Service_Price FROM Service;

-- 6. Find highest and lowest service price.
SELECT MAX(Unit_price) AS Max_Service_Price, MIN(Unit_price) AS Min_Service_Price FROM Service;