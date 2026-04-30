-- Aggregation Practice

-- Medium Level


-- 1. Count doctors in each department.
SELECT COUNT(*) AS No_Doctors, Dept_ID From Doctor GROUP BY Dept_ID;

-- 2. Count appointments for each doctor.
SELECT COUNT(*) AS No_Appointments, Doctor_ID FROM Appointment GROUP BY Doctor_ID;

-- 3. Count appointments by status.
SELECT COUNT(*) AS No_Appointments, Status FROM Appointment GROUP BY Status;

-- 4. Find total billing amount by payment status.
SELECT SUM(Total_Amount) AS Total_Amount, Payment_status FROM Billing GROUP BY Payment_status;

-- 5. Find average service price by service type.
SELECT AVG(Unit_price) AS Average_Price, Service_type FROM Service GROUP BY Service_type;

-- 6. Find total quantity used for each service.
SELECT SUM(Quantity) AS Total_Quantity, Service_ID FROM Appointment_Service GROUP BY Service_ID;