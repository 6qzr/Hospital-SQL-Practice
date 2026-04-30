# Hospital Management System — SQL Project
 
## ERD Summary
 
The database models a hospital system with 8 entities:
 
| Entity | Role |
|---|---|
| Patient | Stores patient personal info |
| Doctor | Stores doctor details and department assignment |
| Department | Groups doctors; managed by a head doctor |
| Appointment | Links a patient to a doctor on a date/time |
| Service | Medical services offered by departments |
| Appointment_Service | Junction table — which services were used per appointment |
| Medical_Record | Diagnosis and treatment info tied to an appointment |
| Billing | Payment info tied to a patient and appointment |
 
---
 
## Mapping Decisions
 
- **Doctor → Department**: Many-to-one. Doctor has a `Dept_ID` FK (works_in) and a self-referencing FK `supervised_by`.
- **Department**: Has a `Head_Doctor_ID` FK referencing Doctor (nullable — a department can exist without a head).
- **Appointment**: Holds both `Patient_ID` and `Doctor_ID` as foreign keys.
- **Appointment_Service**: Junction table with composite PK (`Appointment_ID`, `Service_ID`) and a `Quantity` attribute.
- **Medical_Record**: Linked only to `Appointment_ID` — patient and doctor are derived through the appointment.
- **Billing**: Linked to both `Patient_ID` and `Appointment_ID` directly.
- **Service**: Has an `offered_by` FK referencing `Department`.
---
 
## Errors Faced
 
### 1. Failed to Insert Doctor — IDENTITY with DEFAULT
 
**What happened:** Used `DEFAULT` as the first value without specifying a column list. SQL Server rejected it.
 
**Why:** `DEFAULT` for an identity column only works when you explicitly list the columns and skip the identity column entirely.
 
**Fix:**
```sql
-- Wrong
INSERT INTO Doctor VALUES (DEFAULT, 'Ali', ...);
 
-- Correct
INSERT INTO Doctor (Name, Specialization, ...)
VALUES ('Ali', ...);
``` 

---
 
### 2. Failed to Insert Patient — Wrong Column Order
 
**What happened:** Values were provided in the wrong order — `Email` was placed where `DOB` was expected.
 
**Why:** SQL Server matched values positionally to the column list. A date string in an email position caused a type conversion error.
 
**Error received:**
```
Conversion failed when converting date and/or time from character string.
```
 
**Fix:** Reordered values to match the column list — `DOB` before `Email`.
 
**Side effect:** ID No. 1 was skipped due to the failed insert attempt.
 
---
 
## WHERE vs HAVING
 
| | WHERE | HAVING |
|---|---|---|
| When it runs | Before grouping | After grouping |
| Works on | Individual rows | Grouped/aggregated results |
| Can use aggregates? | No | Yes |
 
**Example:**
```sql
-- WHERE: filter rows before grouping
SELECT Doctor_ID, COUNT(*) FROM Appointment
WHERE Status = 'Completed'
GROUP BY Doctor_ID;
 
-- HAVING: filter after grouping
SELECT Doctor_ID, COUNT(*) AS No_Appointments FROM Appointment
GROUP BY Doctor_ID
HAVING COUNT(*) > 1;
```
 
---
 
## Most Useful Aggregation Queries
 
### Most Used Service
```sql
SELECT Service_ID, SUM(Quantity) AS No_Used
FROM Appointment_Service
GROUP BY Service_ID
ORDER BY No_Used DESC;
```
Ranks all services by total quantity used across all appointments.
 
---
 
### Highest Revenue Service
```sql
SELECT s.Service_ID, SUM(s.Unit_price * aps.Quantity) AS Total
FROM Service s, Appointment_Service aps
GROUP BY s.Service_ID
ORDER BY Total DESC;
```
Calculates revenue per service by multiplying unit price by quantity, then ranks them highest to lowest.