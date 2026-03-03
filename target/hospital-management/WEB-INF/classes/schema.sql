-- Create schema
CREATE SCHEMA IF NOT EXISTS hospitaldb;

-- Use the schema
USE hospitaldb;

-- Table: Doctor
CREATE TABLE doctor (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    degree VARCHAR(50),
    specialty VARCHAR(50),
    experience INT,
    fee DOUBLE
);

-- Table: Patient
CREATE TABLE patient (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    dob DATE,
    contact VARCHAR(20),
    address VARCHAR(255)
);

-- Table: Appointment
CREATE TABLE appointment (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    doctor_id BIGINT,
    patient_id BIGINT,
    appointment_time TIMESTAMP,
    status VARCHAR(20),
    CONSTRAINT fk_doctor FOREIGN KEY (doctor_id) REFERENCES doctor(id),
    CONSTRAINT fk_patient FOREIGN KEY (patient_id) REFERENCES patient(id)
);
