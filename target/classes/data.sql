-- Use the schema
USE hospitaldb;

-- Insert sample doctors
INSERT INTO doctor (name, degree, specialty, experience, fee) VALUES
('Dr. Aishwarya Mali', 'MBBS', 'Cardiology', 10, 1500.00),
('Dr. Omkar Patil', 'MD', 'Neurology', 8, 2000.00),
('Dr. Shubham Kulkarni', 'BDS', 'Dentistry', 5, 800.00);

-- Insert sample patients
INSERT INTO patient (name, gender, dob, phone, address) VALUES
('Sonal Deshmukh', 'Female', '1995-04-12', '9876543210', 'Pune'),
('Rajiv Sharma', 'Male', '1988-11-25', '9123456789', 'Mumbai'),
('Sneha Patil', 'Female', '2000-06-15', '9988776655', 'Solapur');

-- Insert sample appointments
INSERT INTO appointment (doctor_id, patient_id, appointment_time, status) VALUES
(1, 1, '2025-09-20 10:00:00', 'Scheduled'),
(2, 2, '2025-09-21 11:30:00', 'Completed'),
(3, 3, '2025-09-22 14:00:00', 'Scheduled');
