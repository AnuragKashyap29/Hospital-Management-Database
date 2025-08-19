-- 1. List upcoming appointments
SELECT a.AppointmentDate, p.Name AS Patient, d.Name AS Doctor
FROM Appointments a
JOIN Patients p ON a.PatientID = p.PatientID
JOIN Doctors d ON a.DoctorID = d.DoctorID
WHERE a.AppointmentDate >= CURDATE()
ORDER BY a.AppointmentDate;

-- 2. Revenue by doctor
SELECT d.Name AS Doctor, SUM(b.Amount) AS TotalRevenue
FROM Billing b
JOIN Appointments a ON b.AppointmentID = a.AppointmentID
JOIN Doctors d ON a.DoctorID = d.DoctorID
WHERE b.PaymentStatus = 'Paid'
GROUP BY d.Name;

-- 3. Most common diagnoses
SELECT Diagnosis, COUNT(*) AS Cases
FROM Appointments
GROUP BY Diagnosis
ORDER BY Cases DESC;

-- 4. Patient medical history
SELECT p.Name, a.AppointmentDate, a.Diagnosis
FROM Appointments a
JOIN Patients p ON a.PatientID = p.PatientID
WHERE p.PatientID = 1;
