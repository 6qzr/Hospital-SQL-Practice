-- TASK – JOIN PRACTICE (Hospital System)


--==================== PART 1 ====================--

-- 1 --
SELECT p.F_Name, p.L_Name, a.Date FROM Patient p INNER JOIN Appointment a ON p.Patient_ID = a.Patient_ID;

-- 2 --
SELECT dc.Name, dp.Dept_Name FROM Doctor dc INNER JOIN Department dp ON dc.Doctor_ID = dp.Dept_ID;

-- 3 --
SELECT a.Appointment_ID, a.Status, p.F_Name FROM Appointment a INNER JOIN Patient p ON a.Appointment_ID = P.Patient_ID;

-- 4 --
SELECT a.Appointment_ID, d.Name, a.Status FROM Appointment a INNER JOIN Doctor d ON a.Appointment_ID = d.Doctor_ID;

-- 5 --
SELECT S.Service_name, s.Unit_price, dp.Dept_Name FROM Service s INNER JOIN Department dp ON S.Service_ID = dp.Dept_ID;
