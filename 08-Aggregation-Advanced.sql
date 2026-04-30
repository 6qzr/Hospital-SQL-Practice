-- Aggregation Practice

-- Advanced Level


-- 1. Show doctors with more than 1 appointment.
SELECT Doctor_ID, COUNT(*) AS No_Appointments FROM Appointment GROUP BY Doctor_ID HAVING COUNT(*) > 1; 

-- 2. Show services used more than 2 times.
SELECT Service_ID, COUNT(*) AS No_Used FROM Appointment_Service GROUP BY Service_ID HAVING COUNT(*) > 2;

-- 3. Show departments with more than 1 doctor.
SELECT Dept_ID, COUNT(*) AS No_Doctors FROM Doctor GROUP BY Dept_ID HAVING COUNT(*) > 1;

-- 4. Show payment statuses where total amount is more than 50.
SELECT Payment_status, SUM(Total_Amount) AS 'Total Amount' FROM Billing GROUP BY Payment_status HAVING SUM(Total_Amount) > 50;

-- 5. Find the most used service.
SELECT Service_ID, SUM(Quantity) AS No_Used FROM Appointment_Service 
GROUP BY Service_ID
ORDER BY No_Used DESC;

-- 6. Find the highest revenue service using quantity × unit price.
SELECT s.Service_ID, SUM(s.Unit_price * aps.Quantity) AS Total FROM Service s, Appointment_Service aps 
GROUP BY S.Service_ID
ORDER BY Total DESC;