-- Practice UPDATE & DELETE


-- UPDATE

-- 1. Update one appointment from Scheduled to Completed.
SELECT * FROM Appointment;
UPDATE Appointment SET Status='Completed' where Appointment_ID=3;

-- 2. Change one bill from Pending to Paid.
SELECT * FROM Billing;
UPDATE Billing SET Payment_status='Paid' where Bill_ID=10;

-- 3. Increase all service prices by 10%.
SELECT * FROM Service;
UPDATE Service SET Unit_price=Unit_price+(Unit_price*0.1);

-- 4. Update one patient’s phone number.
SELECT * FROM Patient;
UPDATE Patient SET Phone_no='79462895' WHERE Patient_ID=5;

-- 5. Move one doctor to another department.
SELECT * FROM Doctor;
UPDATE Doctor SET Dept_ID=1 WHERE Doctor_ID=7;


-- DELETE

-- 1. Delete one cancelled appointment.
SELECT * FROM Appointment;
DELETE FROM Appointment WHERE Appointment_ID=5;
-- Failed due to Appointment_ID exists in Appointment_Service table
SELECT * FROM Appointment_Service;
DELETE FROM Appointment_Service WHERE Appointment_ID=5;
DELETE FROM Appointment WHERE Appointment_ID=5;

-- 2. Delete one service that was never used.
SELECT * FROM Appointment_Service;
DELETE FROM Service WHERE Service_ID=7;

-- 3. Delete one billing record entered by mistake
SELECT * FROM Billing;
DELETE FROM Billing WHERE Bill_ID=7;

-- 4. Try to delete a patient who has appointments and explain why it fails.
SELECT * FROM Appointment;
DELETE FROM Patient WHERE Patient_ID=3;
-- Got the error: The DELETE statement conflicted with the REFERENCE constraint 
-- "FK__Appointme__Patie__2F10007B". The conflict occurred in database "HSQLP", table "dbo.Appointment", column 'Patient_ID'.
-- because the patient ID is being used as FK in Appointment table.
;

