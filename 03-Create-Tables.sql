-- ============================================================
-- Hospital SQL Practice
-- SQL Implementation (SQL Server)
-- ============================================================

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'HSQLP')
    CREATE DATABASE HSQLP;
GO

USE HSQLP;
GO

CREATE TABLE Patient (
	Patient_ID		INT				PRIMARY KEY	IDENTITY(1,1),
	F_Name			VARCHAR(10)		NOT NULL,
	L_Name			VARCHAR(10)		NOT NULL,
	Phone_no		CHAR(8)			NOT NULL,
	DOB				DATE			NOT NULL,
	Email			VARCHAR(50),
	Address			VARCHAR(50),
	Blood_group		VARCHAR(3),
	Gender			VARCHAR(6)
);

CREATE TABLE Department (
    Dept_ID         INT             PRIMARY KEY IDENTITY(1,1),
    Dept_Name       VARCHAR(100)    NOT NULL,
    Location        VARCHAR(100),
	No_of_doctors   INT,
	Contact_number  CHAR(8),
    Head_Doctor_ID  INT
);

CREATE TABLE Doctor (
    Doctor_ID       INT             PRIMARY KEY IDENTITY(1,1),
    Name			VARCHAR(50)     NOT NULL,
    Specialization  VARCHAR(100),
	Phone_no		CHAR(8)			NOT NULL,
	Email			VARCHAR(50),
	License_no		VARCHAR(20),
	Qualification	VARCHAR(20),	
	Years_of_experience	INT,
    Dept_ID         INT             NOT NULL,
	Supervisor_ID	INT,
    FOREIGN KEY (Dept_ID)		REFERENCES Department(Dept_ID),
	FOREIGN KEY (Supervisor_ID) REFERENCES Doctor(Doctor_ID)
);

ALTER TABLE Department
    ADD CONSTRAINT fk_head_doctor
    FOREIGN KEY (Head_Doctor_ID) REFERENCES Doctor(Doctor_ID);

CREATE TABLE Appointment (
    Appointment_ID  INT             PRIMARY KEY IDENTITY(1,1),
    Date            DATE            NOT NULL,
    Time            TIME            NOT NULL,
    Status          VARCHAR(15)     NOT NULL CHECK (Status IN ('Scheduled', 'Completed', 'Cancelled')),
    Appointment_type            VARCHAR(20)  CHECK (Appointment_type IN ('Consultation', 'Follow-up', 'Emergency')),
	Reason			VARCHAR(100),
    Patient_ID      INT             NOT NULL,
    Doctor_ID       INT             NOT NULL,
    FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID),
    FOREIGN KEY (Doctor_ID)  REFERENCES Doctor(Doctor_ID)
);

CREATE TABLE Service (
    Service_ID      INT             PRIMARY KEY IDENTITY(1,1),
    Service_name    VARCHAR(100)    NOT NULL,
    Service_type    VARCHAR(50)		CHECK (Service_type IN ('Consultation', 'Lab Test', 'X-Ray', 'Surgery', 'Treatment')),
    Unit_price      DECIMAL(10, 2)  NOT NULL,
    Description     VARCHAR(50)
);

ALTER TABLE Service ADD offered_by INT;

ALTER TABLE Service
    ADD CONSTRAINT fk_offered_by_department
    FOREIGN KEY (offered_by) REFERENCES Department(Dept_ID);

ALTER TABLE Service
    ALTER COLUMN Service_name VARCHAR(50);

ALTER TABLE Service
    ALTER COLUMN Description VARCHAR(100);
 
CREATE TABLE Appointment_Service (
    Appointment_ID  INT             NOT NULL,
    Service_ID      INT             NOT NULL,
    Quantity        INT             NOT NULL DEFAULT 1,
    PRIMARY KEY (Appointment_ID, Service_ID),
    FOREIGN KEY (Appointment_ID) REFERENCES Appointment(Appointment_ID),
    FOREIGN KEY (Service_ID)     REFERENCES Service(Service_ID)
);

CREATE TABLE Medical_Record (
    Record_ID       INT             PRIMARY KEY IDENTITY(1,1),
	Visit_Date      DATE            NOT NULL,
    Diagnosis       VARCHAR(MAX),
    Treatment_plan  VARCHAR(MAX),
    Appointment_ID  INT             NOT NULL,
	Prescribed_medications  VARCHAR(MAX),
	Doctor_notes	VARCHAR(MAX),
	Follow_up_required		VARCHAR(MAX),
    Patient_ID      INT             NOT NULL,
    Doctor_ID       INT             NOT NULL,
    FOREIGN KEY (Appointment_ID) REFERENCES Appointment(Appointment_ID),
);

ALTER TABLE Medical_Record DROP COLUMN Patient_ID;
ALTER TABLE Medical_Record DROP COLUMN Doctor_ID;
 
CREATE TABLE Billing (
    Bill_ID         INT             PRIMARY KEY IDENTITY(1,1),
    Total_Amount    DECIMAL(10, 2)  NOT NULL,
	Payment_status	VARCHAR(6)		CHECK (Payment_status IN ('Paid', 'Pending', 'Partial')),
	Payment_method	VARCHAR(9)		CHECK (Payment_method IN ('Cash', 'Card', 'Insurance')),
    Due_date        DATE            NOT NULL,
    Appointment_ID  INT             NOT NULL,
    Patient_ID      INT				NOT NULL,
    -- total based on: Services provided during appointment (Service × Quantity × Unit_price)
    FOREIGN KEY (Appointment_ID) REFERENCES Appointment(Appointment_ID),
    FOREIGN KEY (Patient_ID)	 REFERENCES Patient(Patient_ID)
);

ALTER TABLE Billing ADD Date Date;
ALTER TABLE Billing ALTER COLUMN Payment_status VARCHAR(7);