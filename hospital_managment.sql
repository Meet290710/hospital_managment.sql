CREATE DATABASE IF NOT EXISTS HospitalDB;
USE HospitalDB;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    dob DATE,
    gender VARCHAR(10),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    address TEXT,
    registration_date DATE
);

INSERT INTO Patients (name, dob, gender, phone_number, email, address, registration_date) VALUES
('Amit Shah','1990-05-10','Male','9876543210','amit@gmail.com','Surat','2024-01-10'),
('Riya Patel','1995-08-20','Female','9876543211','riya@gmail.com','Ahmedabad','2024-02-15'),
('John Doe','1985-03-12','Male','9876543212','john@gmail.com','Mumbai','2023-12-01'),
('Sara Khan','1992-07-25','Female','9876543213','sara@gmail.com','Delhi','2024-03-01'),
('Rahul Mehta','1988-11-11','Male','9876543214','rahul@gmail.com','Pune','2023-11-20'),
('Priya Sharma','1993-06-18','Female','9876543215','priya@gmail.com','Jaipur','2024-04-01'),
('Arjun Singh','1991-09-09','Male','9876543216','arjun@gmail.com','Lucknow','2024-04-10'),
('Neha Verma','1996-12-12','Female','9876543217','neha@gmail.com','Indore','2023-10-10'),
('Karan Patel','1989-01-15','Male','9876543218','karan@gmail.com','Rajkot','2024-02-01'),
('Anjali Desai','1994-04-04','Female','9876543219','anjali@gmail.com','Vadodara','2024-03-20');

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    specialization VARCHAR(100),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    available_days VARCHAR(50),
    consultation_fee DECIMAL(10,2),
    experience_years INT
);

INSERT INTO Doctors (name, specialization, phone_number, email, available_days, consultation_fee, experience_years) VALUES
('Dr. Mehta','Cardiology','9000000001','mehta@hospital.com','Mon-Fri',1500,18),
('Dr. Shah','Neurology','9000000002','shah@hospital.com','Mon-Sat',1200,10),
('Dr. Patel','Dermatology','9000000003','patel@hospital.com','Tue-Sun',800,6),
('Dr. Jain','Orthopedic','9000000004','jain@hospital.com','Mon-Fri',1000,4),
('Dr. Khan','General','9000000005','khan@hospital.com','All Days',500,20);

CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100)
);

INSERT INTO Departments (department_name) VALUES
('Cardiology'),('Neurology'),('Dermatology'),('Orthopedic'),('General');

CREATE TABLE Doctor_Department (
    doctor_id INT,
    department_id INT,
    PRIMARY KEY (doctor_id, department_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

INSERT INTO Doctor_Department VALUES
(1,1),(2,2),(3,3),(4,4),(5,5);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status) VALUES
(1,1,'2024-04-01','Completed'),
(2,2,'2024-04-02','Scheduled'),
(3,3,'2024-04-03','Cancelled'),
(4,4,'2024-04-04','Completed'),
(5,5,'2024-04-05','Completed'),
(6,1,'2024-04-06','Scheduled'),
(7,2,'2024-04-07','Completed'),
(8,3,'2024-04-08','Completed'),
(9,4,'2024-04-09','Scheduled'),
(10,5,'2024-04-10','Completed');

CREATE TABLE Medical_Records (
    record_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    diagnosis TEXT,
    prescription TEXT,
    treatment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Medical_Records (patient_id, doctor_id, diagnosis, prescription, treatment_date) VALUES
(1,1,'Hypertension','Amlodipine','2024-04-01'),
(1,1,'BP Check','Continue meds','2024-04-10'),
(1,1,'Routine','Normal','2024-04-20'),
(2,2,'Migraine','Tablet','2024-04-02'),
(2,2,'Follow-up','MRI','2024-04-15'),
(3,3,'Allergy','Cream','2024-04-03'),
(4,4,'Fracture','Rest','2024-04-04'),
(5,5,'Fever','Paracetamol','2024-04-05'),
(6,1,'Heart Issue','ECG','2024-04-06'),
(7,2,'Headache','Medicine','2024-04-07'),
(8,3,'Acne','Gel','2024-04-08');


CREATE TABLE Billing (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    appointment_id INT,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    payment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

INSERT INTO Billing (patient_id, appointment_id, amount, payment_status, payment_date) VALUES
(1,1,1500,'Paid','2024-04-01'),
(4,4,1000,'Paid','2024-04-04'),
(5,5,500,'Pending',NULL),
(7,7,1200,'Paid','2024-04-07'),
(8,8,800,'Paid','2024-04-08');



--1. Implement CRUD Operations

INSERT INTO Patients (name,dob,gender) VALUES ('Test','2000-01-01','Male');
UPDATE Patients SET address='Updated Address' WHERE patient_id=1;
DELETE FROM Appointments WHERE status='Cancelled' AND appointment_date < CURDATE() - INTERVAL 6 MONTH;

-- 2. Use SQL Clauses

SELECT * FROM Patients WHERE registration_date >= CURDATE() - INTERVAL 1 YEAR;

SELECT patient_id, SUM(amount) total FROM Billing GROUP BY patient_id ORDER BY total DESC LIMIT 5;

SELECT * FROM Doctors WHERE consultation_fee > 1000;

-- 3. Apply SQL Operators

SELECT * FROM Appointments WHERE status='Scheduled' AND doctor_id=3;

SELECT * FROM Doctors WHERE specialization='Cardiology' OR specialization='Neurology';

SELECT * FROM Patients WHERE patient_id NOT IN (
SELECT patient_id FROM Appointments WHERE appointment_date >= CURDATE() - INTERVAL 1 YEAR);

-- 4. Sorting & Grouping Data

SELECT * FROM Doctors ORDER BY specialization;

SELECT doctor_id, COUNT(*) total_patients FROM Appointments GROUP BY doctor_id;

SELECT d.department_name, SUM(b.amount)
FROM Billing b
JOIN Appointments a ON b.appointment_id=a.appointment_id
JOIN Doctors doc ON a.doctor_id=doc.doctor_id
JOIN Doctor_Department dd ON doc.doctor_id=dd.doctor_id
JOIN Departments d ON dd.department_id=d.department_id
GROUP BY d.department_name;

-- 5. Use Aggregate Functions

SELECT SUM(amount) FROM Billing;

SELECT doctor_id, COUNT(*) visits FROM Appointments GROUP BY doctor_id ORDER BY visits DESC LIMIT 1;

SELECT AVG(consultation_fee) FROM Doctors;

-- 7. Implement Joins

SELECT d.name, dept.department_name
FROM Doctors d
JOIN Doctor_Department dd ON d.doctor_id=dd.doctor_id
JOIN Departments dept ON dd.department_id=dept.department_id;

SELECT p.name
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id=a.patient_id
WHERE a.status='Completed';

SELECT a.appointment_id
FROM Billing b
RIGHT JOIN Appointments a ON b.appointment_id=a.appointment_id
WHERE b.invoice_id IS NULL;

-- FULL OUTER JOIN (MySQL workaround)
SELECT p.name
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id=a.patient_id
WHERE a.appointment_id IS NULL;

-- 8. Use Subqueries

SELECT * FROM Doctors WHERE doctor_id IN (
SELECT doctor_id FROM Appointments GROUP BY doctor_id HAVING COUNT(*) > 2);

SELECT patient_id FROM Billing GROUP BY patient_id ORDER BY SUM(amount) DESC LIMIT 1;

SELECT * FROM Appointments WHERE doctor_id IN (
SELECT doctor_id FROM Doctors WHERE specialization='Dermatology');

-- 9. Implement Date & Time Functions

SELECT MONTH(appointment_date), COUNT(*) FROM Appointments GROUP BY MONTH(appointment_date);

SELECT DATE_FORMAT(treatment_date,'%d-%m-%Y') FROM Medical_Records;

-- 10. Use String Manipulation Functions

SELECT UPPER(name) FROM Patients;
SELECT TRIM(name) FROM Doctors;
SELECT IFNULL(phone_number,'Not Available') FROM Patients;

-- 11. Implement Window Functions

RANK() OVER (ORDER BY COUNT(*) DESC) rank_no
FROM Appointments
GROUP BY doctor_id;

SELECT MONTH(payment_date),
SUM(amount) OVER (ORDER BY MONTH(payment_date)) cumulative_revenue
FROM Billing;

SELECT appointment_id,
COUNT(*) OVER (ORDER BY appointment_date) running_total
FROM Appointments;

-- 12. Apply SQL CASE Expressions

SELECT patient_id,
CASE
WHEN COUNT(record_id) > 5 THEN 'High'
WHEN COUNT(record_id) BETWEEN 3 AND 5 THEN 'Medium'
ELSE 'Low'
END risk_level
FROM Medical_Records
GROUP BY patient_id;

SELECT name,
CASE
WHEN experience_years > 15 THEN 'Senior'
WHEN experience_years BETWEEN 5 AND 15 THEN 'Mid-Level'
ELSE 'Junior'
END AS doctor_level
FROM Doctors;