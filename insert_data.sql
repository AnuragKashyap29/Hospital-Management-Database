INSERT INTO Patients VALUES
(1, 'Amit Sharma', 'Male', '1990-05-14', '9876543210'),
(2, 'Neha Singh', 'Female', '1985-10-20', '9876501234'),
(3, 'Rahul Verma', 'Male', '1992-12-02', '9876123456');

INSERT INTO Doctors VALUES
(1, 'Dr. Priya Kapoor', 'Cardiologist'),
(2, 'Dr. Arjun Mehta', 'Dermatologist');

INSERT INTO Appointments VALUES
(1, 1, 1, '2024-07-15', 'Hypertension'),
(2, 2, 2, '2024-07-16', 'Skin Allergy'),
(3, 3, 1, '2024-07-18', 'Chest Pain');

INSERT INTO Billing VALUES
(1, 1, 2000.00, 'Paid'),
(2, 2, 1500.00, 'Paid'),
(3, 3, 2500.00, 'Pending');
