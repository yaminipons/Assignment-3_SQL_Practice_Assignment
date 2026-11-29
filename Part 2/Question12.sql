CREATE TABLE HospitalPatient(
    patient_id INT,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(20),
    city VARCHAR(50),
);
INSERT INTO HospitalPatient(patient_id,patient_name,age,gender,city)
VALUES
    (201, 'Arun Kumar', 30, 'Male', 'Chennai'),
    (202, 'Priya Sharma', 29, 'Female', 'Coimbatore'),
    (203, 'Karthik Rajn', 42, 'Male', 'Madurai');
