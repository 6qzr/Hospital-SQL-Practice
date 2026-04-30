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


--==================== PART 2 ====================--

-- 6 --
SELECT a.Appointment_ID, a.Status, p.F_Name FROM Appointment a INNER JOIN Patient p ON a.Appointment_ID = P.Patient_ID WHERE a.Status='Completed';

-- 7 --
SELECT dc.Name, dp.Dept_Name FROM Doctor dc INNER JOIN Department dp ON dc.Doctor_ID = dp.Dept_ID WHERE dp.Dept_Name='Cardiology';

-- 8 --
SELECT S.Service_name, s.Unit_price, dp.Dept_Name FROM Service s INNER JOIN Department dp ON S.Service_ID = dp.Dept_ID WHERE s.Unit_price > 20;


--==================== PART 3 ====================--

-- 9 --
SELECT p.F_Name AS Patient_Name, a.Date, d.Name AS Doctor_Name FROM Patient p, Appointment a, Doctor d WHERE p.Patient_ID = a.Patient_ID AND a.Appointment_ID = d.Doctor_ID;

-- 10 --
SELECT p.F_Name AS Patient_Name, a.Status, d.Dept_Name FROM Patient p, Appointment a, Department d, Doctor dc WHERE p.Patient_ID = a.Patient_ID AND a.Appointment_ID = dc.Doctor_ID AND dc.Dept_ID = d.Dept_ID;

-- 11 --
SELECT p.F_Name AS Patient_Name, s.Service_name, aps.Quantity FROM Patient p, Appointment a, Appointment_Service aps, Service s WHERE p.Patient_ID = a.Patient_ID AND a.Appointment_ID = aps.Appointment_ID AND aps.Appointment_ID = s.Service_ID;

-- 12 --
SELECT p.F_Name AS Patient_Name, s.Service_name, d.Name, a.Date FROM Patient p, Doctor d, Appointment a, Appointment_Service aps, Service s WHERE p.Patient_ID = a.Patient_ID AND a.Appointment_ID = d.Doctor_ID AND aps.Appointment_ID = s.Service_ID;
