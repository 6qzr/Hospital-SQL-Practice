-- Sample Data for Practice

-- 1. Department
INSERT INTO Department (Dept_Name, Location, No_of_doctors, Contact_number, Head_Doctor_ID) VALUES
('Cardiology', 'First Floor', 2, '24560001', NULL),
('Neurology', 'Second Floor', 2, '24560002', NULL),
('Orthopedics', 'Third Floor', 2, '24560003', NULL),
('General Medicine', 'Ground Floor', 2, '24560004', NULL);

-- 2. Doctor
INSERT INTO Doctor (Name, Specialization, Phone_no, Email, License_no, Qualification, Years_of_experience, Dept_ID, Supervisor_ID) VALUES
('Dr. Ahmed', 'Cardiologist', '91234567', 'ahmed@hospital.com', 'LIC1001', 'MD Cardiology', 10, 1, NULL),
('Dr. Khalid', 'Neurologist', '91234569', 'khalid@hospital.com', 'LIC1003', 'MD Neurology', 9, 2, NULL),
('Dr. Ali', 'Orthopedic', '91234571', 'ali@hospital.com', 'LIC1005', 'MD Orthopedics', 8, 3, NULL),
('Dr. Hassan', 'General Physician', '91234573', 'hassan@hospital.com', 'LIC1007', 'MBBS', 12, 4, NULL),
('Dr. Sara', 'Cardiologist', '91234568', 'sara@hospital.com', 'LIC1002', 'MD Cardiology', 7, 1, 1),
('Dr. Noor', 'Neurologist', '91234570', 'noor@hospital.com', 'LIC1004', 'MD Neurology', 6, 2, 2),
('Dr. Mona', 'Orthopedic', '91234572', 'mona@hospital.com', 'LIC1006', 'MD Orthopedics', 5, 3, 3),
('Dr. Fatma', 'General Physician', '91234574', 'fatma@hospital.com', 'LIC1008', 'MBBS', 4, 4, 4);

-- Assign the supervisors as department heads
UPDATE Department SET Head_Doctor_ID = 1 WHERE Dept_Name = 'Cardiology';
UPDATE Department SET Head_Doctor_ID = 2 WHERE Dept_Name = 'Neurology';
UPDATE Department SET Head_Doctor_ID = 3 WHERE Dept_Name = 'Orthopedics';
UPDATE Department SET Head_Doctor_ID = 4 WHERE Dept_Name = 'General Medicine';

-- 3. Patient
INSERT INTO Patient (F_Name, L_Name, Phone_no, Email, Address, DOB, Blood_group, Gender) VALUES
('Salim', 'Al-Harthi', '92345671', 'salim@email.com', 'Muscat', '1995-05-10', 'O+', 'Male'),
('Aisha', 'Al-Balushi', '92345672', 'aisha@email.com', 'Seeb', '1998-07-15', 'A+', 'Female'),
('Khalfan', 'Al-Rawahi', '92345673', 'khalfan@email.com', 'Barka', '1990-03-22', 'B+', 'Male'),
('Noor', 'Al-Mamari', '92345674', 'noor@email.com', 'Muscat', '2000-11-01', 'AB+', 'Female'),
('Huda', 'Al-Saadi', '92345675', 'huda@email.com', 'Nizwa', '1993-02-14', 'O-', 'Female'),
('Saeed', 'Al-Kindi', '92345676', 'saeed@email.com', 'Sohar', '1988-09-09', 'A-', 'Male'),
('Maryam', 'Al-Hinai', '92345677', 'maryam@email.com', 'Muscat', '1996-12-30', 'B-', 'Female'),
('Ali', 'Al-Abri', '92345678', 'ali@email.com', 'Ibri', '1992-06-18', 'O+', 'Male');

-- 4. Service
INSERT INTO Service (Service_name, Service_type, Unit_price, Description, offered_by) VALUES
('Consultation', 'Consultation', 15.000, 'General doctor consultation', 4),
('ECG', 'Lab Test', 20.000, 'Heart test', 1),
('MRI', 'X-Ray', 50.000, 'Brain scan', 2),
('X-Ray', 'X-Ray', 25.000, 'Bone scan', 3),
('Blood Test', 'Lab Test', 10.000, 'Basic blood test', 4),
('Physiotherapy', 'Treatment', 30.000, 'Physical therapy session', 3),
('Minor Surgery', 'Surgery', 200.000, 'Small surgical procedure', 3),
('Follow-up Visit', 'Consultation', 10.000, 'Follow-up appointment', 4);

-- 5. Appointment
INSERT INTO Appointment (Date, Time, Status, Appointment_type, Reason, Patient_ID, Doctor_ID) VALUES
('2026-04-01', '09:00', 'Completed', 'Consultation', 'Chest pain', 2, 1),
('2026-04-02', '10:00', 'Completed', 'Emergency', 'Headache', 3, 3),
('2026-04-03', '11:00', 'Scheduled', 'Follow-up', 'Knee pain', 4, 5),
('2026-04-04', '12:00', 'Completed', 'Consultation', 'Fever', 5, 7),
('2026-04-05', '09:30', 'Cancelled', 'Consultation', 'Back pain', 6, 6),
('2026-04-06', '10:30', 'Completed', 'Emergency', 'Heart check', 7, 2),
('2026-04-07', '11:30', 'Completed', 'Consultation', 'Bone injury', 8, 5),
('2026-04-08', '12:30', 'Scheduled', 'Consultation', 'General checkup', 9, 8),
('2026-04-09', '09:15', 'Completed', 'Follow-up', 'Follow-up heart test', 2, 1),
('2026-04-10', '10:15', 'Completed', 'Consultation', 'Migraine', 3, 4);

-- 6. Appointment_Service
INSERT INTO Appointment_Service VALUES
(1, 1, 1),
(1, 2, 1),
(2, 3, 1),
(2, 5, 2),
(3, 4, 1),
(4, 1, 1),
(4, 5, 1),
(5, 6, 2),
(6, 2, 1),
(6, 1, 1),
(7, 4, 1),
(7, 6, 1),
(8, 1, 1),
(9, 2, 1),
(9, 8, 1),
(10, 3, 1),
(10, 1, 1);

-- 7. Medical_Record
INSERT INTO Medical_Record (Visit_Date, Diagnosis, Treatment_plan, Prescribed_medications, Doctor_notes, Follow_up_required, Appointment_ID) VALUES
('2026-04-01', 'Mild chest pain', 'Medication and rest', 'Painkiller', 'Patient stable', 'Yes', 1),
('2026-04-02', 'Migraine symptoms', 'MRI and medication', 'Migraine medicine', 'Needs follow-up', 'Yes', 2),
('2026-04-04', 'Fever infection', 'Antibiotics', 'Antibiotic', 'Monitor temperature', 'No', 4),
('2026-04-06', 'Heart rhythm issue', 'ECG follow-up', 'Heart medication', 'Needs monitoring', 'Yes', 6),
('2026-04-07', 'Minor bone injury', 'Physiotherapy', 'Pain relief', 'Improving', 'Yes', 7),
('2026-04-09', 'Heart follow-up', 'Continue treatment', 'Same medication', 'Better condition', 'No', 9),
('2026-04-10', 'Headache issue', 'MRI review', 'Painkiller', 'Check scan result', 'Yes', 10);

-- 8. Billing
INSERT INTO Billing (Date, Total_Amount, Payment_status, Payment_method, Due_date, Patient_ID, Appointment_ID) VALUES
('2026-04-01', 35.000, 'Paid', 'Card', '2026-04-05', 2, 1),
('2026-04-02', 70.000, 'Partial', 'Insurance', '2026-04-06', 3, 2),
('2026-04-04', 25.000, 'Paid', 'Cash', '2026-04-08', 5, 4),
('2026-04-06', 35.000, 'Paid', 'Card', '2026-04-10', 7, 6),
('2026-04-07', 55.000, 'Pending', 'Cash', '2026-04-11', 8, 7),
('2026-04-09', 30.000, 'Paid', 'Card', '2026-04-13', 2, 9),
('2026-04-10', 65.000, 'Partial', 'Insurance', '2026-04-14', 3, 10);