
CREATE DATABASE IF NOT EXISTS answers; 

USE answers; 

DROP TABLE IF EXISTS Appointment; 
DROP TABLE IF EXISTS Patient; 
DROP TABLE IF EXISTS Doctor; 

# question 3.1 
CREATE TABLE Patient(
	PatientID INT UNIQUE NOT NULL, 
    PatientName VARCHAR(50) NOT NULL, 
    PatientSurname VARCHAR(50) NOT NULL, 
    PatientDOB DATE NOT NULL, 
    PRIMARY KEY(PatientID) 
); 

# question 3.2 
CREATE TABLE Doctor(
	DoctorID INT UNIQUE NOT NULL, 
    DoctorName VARCHAR(50) NOT NULL, 
    DoctorSurname VARCHAR(50) NOT NULL, 
    PRIMARY KEY(DoctorID) 
); 

# question 3.3 
CREATE TABLE Appointment(
	AppointmentID INT UNIQUE NOT NULL, 
	PatientID INT NOT NULL, 
	DoctorID INT NOT NULL, 
	AppointmentDate DATE NOT NULL, 
	AppointmentTime TIME NOT NULL, 
	AppointmentDuration INT NOT NULL, 
    PRIMARY KEY(AppointmentID), 
    FOREIGN KEY (PatientID) 
		REFERENCES Patient(PatientID) , 
	FOREIGN KEY (DoctorID) 
		REFERENCES Doctor(DoctorID) 
); 

# question 3.4 
INSERT INTO Patient(PatientID, PatientName, PatientSurname, PatientDOB)
VALUES (1, 'Debbie', 'Theart', '1980-03-17') , 
(2, 'Thomas', 'Duncan', '1976-08-12'); 

INSERT INTO Doctor(DoctorID, DoctorName, DoctorSurname)
VALUES (1, 'Zintle', 'Nukani') , 
(2, 'Ravi', 'Maharaj'); 

INSERT INTO Appointment(AppointmentID, AppointmentDate, AppointmentTime, AppointmentDuration, DoctorID, PatientID)
VALUES (1, '2025-01-15', '09:00', 15, 2, 1) , 
(2, '2025-01-18', '15:00', 30, 2, 2) , 
(3, '2025-01-20', '10:00', 15, 1, 1) , 
(4, '2025-01-21', '11:00', 15, 2, 1); 

# question 3.5 
SELECT * FROM Appointment
WHERE AppointmentDate BETWEEN '2025-01-16' AND '2025-01-20'; 
# inclusive range 

# question 3.6 
SELECT p.PatientName, p.PatientSurname, COUNT(a.AppointmentID) AS Appointments 
FROM Patient p 
INNER JOIN Appointment a ON p.PatientID = a.PatientID 
GROUP BY a.PatientID 
ORDER BY Appointments DESC; 

# question 3.7 
DROP VIEW IF EXISTS doctor_2s_patients; 

CREATE VIEW doctor_2s_patients AS
SELECT p.PatientName, p.PatientSurname 
FROM Appointment a 
INNER JOIN Doctor d ON a.DoctorID = d.DoctorID
INNER JOIN Patient p ON a.PatientID = p.PatientID
WHERE a.DoctorID = 2 
ORDER BY PatientSurname ASC;

SELECT * FROM doctor_2s_patients; 
