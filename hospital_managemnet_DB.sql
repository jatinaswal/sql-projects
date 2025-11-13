
-- =============== HOSPITAL MANAGEMENT DATABASE PROJECT ================


-- Table: province_names
create database hospital_db;
use hospital_db;
CREATE TABLE province_names (
    province_id CHAR(2) PRIMARY KEY,
    province_name VARCHAR(30)
);

-- Table: doctors
CREATE TABLE doctors (
    doctor_id INTEGER PRIMARY KEY,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    specialty VARCHAR(25)
);

-- Table: patients
CREATE TABLE patients (
    patient_id INTEGER PRIMARY KEY,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    gender CHAR(1),
    birth_date DATE,
    city VARCHAR(30),
    province_id CHAR(2),
    allergies VARCHAR(80),
    height DECIMAL(3,0),
    weight DECIMAL(4,0),
    FOREIGN KEY (province_id) REFERENCES province_names(province_id)
);

-- Table: admissions
CREATE TABLE admissions (
    patient_id INT,
    admission_date DATE,
    discharge_date DATE,
    diagnosis VARCHAR(50),
    attending_doctor_id INT,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (attending_doctor_id) REFERENCES doctors(doctor_id)
);

-- Table: province_names
INSERT INTO province_names VALUES
('DL', 'Delhi'),
('MH', 'Maharashtra'),
('KA', 'Karnataka'),
('TN', 'Tamil Nadu'),
('UP', 'Uttar Pradesh'),
('RJ', 'Rajasthan');

-- Table: doctors
INSERT INTO doctors VALUES
(1, 'Amit', 'Verma', 'Cardiology'),
(2, 'Neha', 'Reddy', 'Neurology'),
(3, 'Rohan', 'Sharma', 'Orthopedics'),
(4, 'Priya', 'Menon', 'Pediatrics'),
(5, 'Karan', 'Singh', 'General Medicine'),
(6, 'Isha', 'Patel', 'Dermatology'),
(7, 'Arjun', 'Das', 'Psychiatry'),
(8, 'Meera', 'Nair', 'Gynecology'),
(9, 'Rajeev', 'Kapoor', 'ENT'),
(10, 'Simran', 'Joshi', 'Oncology');

-- Table: patients
INSERT INTO patients VALUES
(101, 'Rahul', 'Gupta', 'M', '1990-03-12', 'New Delhi', 'DL', 'Penicillin', 175, 72),
(102, 'Sneha', 'Patel', 'F', '1985-07-22', 'Mumbai', 'MH', 'None', 160, 60),
(103, 'Arjun', 'Mehta', 'M', '2000-10-05', 'Bangalore', 'KA', 'Dust', 180, 78),
(104, 'Kavita', 'Rao', 'F', '1995-02-18', 'Chennai', 'TN', 'Pollen', 158, 55),
(105, 'Vivek', 'Sinha', 'M', '1978-09-30', 'Lucknow', 'UP', 'Peanuts', 172, 68),
(106, 'Neeraj', 'Kumar', 'M', '1993-12-09', 'Jaipur', 'RJ', 'None', 170, 70),
(107, 'Riya', 'Chopra', 'F', '2001-04-14', 'New Delhi', 'DL', 'Seafood', 165, 58),
(108, 'Manish', 'Agarwal', 'M', '1988-01-25', 'Mumbai', 'MH', 'Dust', 177, 80),
(109, 'Anjali', 'Mishra', 'F', '1992-06-20', 'Bangalore', 'KA', 'None', 162, 52),
(110, 'Sameer', 'Yadav', 'M', '1983-11-11', 'Chennai', 'TN', 'Penicillin', 173, 76),
(111, 'Deepika', 'Nair', 'F', '1997-05-10', 'Lucknow', 'UP', 'None', 164, 59),
(112, 'Rakesh', 'Goyal', 'M', '1975-09-15', 'Jaipur', 'RJ', 'Latex', 179, 82),
(113, 'Nisha', 'Kaur', 'F', '1989-03-02', 'New Delhi', 'DL', 'Peanuts', 166, 63),
(114, 'Mohit', 'Reddy', 'M', '1991-12-28', 'Hyderabad', 'TN', 'None', 174, 69),
(115, 'Sakshi', 'Bansal', 'F', '1996-10-19', 'Pune', 'MH', 'Pollen', 161, 56);

-- Table: admissions
INSERT INTO admissions VALUES
(101, '2025-01-10', '2025-01-15', 'Chest Pain', 1),
(102, '2025-02-05', '2025-02-09', 'Migraine', 2),
(103, '2025-03-12', '2025-03-18', 'Fracture', 3),
(104, '2025-04-01', '2025-04-07', 'Fever', 5),
(105, '2025-05-22', '2025-05-29', 'Allergy', 6),
(106, '2025-06-03', '2025-06-10', 'Depression', 7),
(107, '2025-07-14', '2025-07-18', 'Skin Rash', 6),
(108, '2025-07-20', '2025-07-27', 'Fracture', 3),
(109, '2025-08-10', '2025-08-13', 'Pregnancy Checkup', 8),
(110, '2025-09-01', '2025-09-04', 'Throat Infection', 9),
(111, '2025-09-10', '2025-09-15', 'Cancer Screening', 10),
(112, '2025-09-20', '2025-09-25', 'Fever', 5),
(113, '2025-10-05', '2025-10-12', 'Chest Pain', 1),
(114, '2025-10-15', '2025-10-18', 'Migraine', 2),
(115, '2025-10-22', '2025-10-28', 'Skin Rash', 6);

-- ============= Queries:- ===============

-- 1. Number of patients per province:
select 
     pn.province_name as province_names, 
     count(p.patient_id) as total_patients
from province_names pn
join patients p
   on pn.province_id = p.province_id
group by pn.province_name;

-- 2. Top doctors by number of admissions handled.
select 
     d.doctor_id, 
     concat(d.first_name,' ',d.last_name) as doctor_name, 
     count(a.patient_id) as total_patients
from doctors d
join admissions a
    on d.doctor_id = a.attending_doctor_id
group by d.doctor_id
order by total_patients desc;

-- 3. Average hospital stay duration per diagnosis:
select
     diagnosis, 
     avg(datediff(discharge_date,admission_date)) as avg_days
from admissions
group by diagnosis;

-- 4. Patients with allergies:
SELECT 
     concat(first_name,' ',last_name) as patient_name, 
     allergies 
FROM patients 
WHERE allergies <> 'None';

-- 5. List patient name, diagnosis, and attending doctor:
select
     concat(p.first_name,' ',p.last_name) as patient_name,
     a.diagnosis,
	 concat(d.first_name,' ',d.last_name) as doctor_name,
     a.attending_doctor_id as doctor_id
from patients p
join admissions a
   on p.patient_id = a.patient_id
join doctors d
   on a.attending_doctor_id = d.doctor_id;
   
-- 6. Average weight and height of patients per province
select pn.province_name,
       avg(p.height) as avg_height,
       avg(p.weight) as avg_weight
from patients p
join province_names pn on p.province_id = pn.province_id
group by pn.province_name;

-- 7. Patients in each province:
select
	 pn.province_name, count(p.patient_id) as total_patients
from patients p
join province_names pn on p.province_id = pn.province_id
group by pn.province_name;

-- 8. State with the highest number of patients:
select 
	 pn.province_name as province_name, 
     count(p.patient_id) as total_patients
from patients p 
join province_names pn
   on p.province_id = pn.province_id
group by pn.province_name
order by total_patients desc
limit 1 ;

-- 9. How many days each patient stayed admitted in the hospital:
select 
     concat(p.first_name,' ',p.last_name) as patient_name, 
     sum(datediff(a.discharge_date,a.admission_date)) as total_days
from patients p
join admissions a
    on p.patient_id = a.patient_id
group by concat(p.first_name,' ',p.last_name);

-- 10. Find the youngest and oldest patients: 
select 
    (select concat(first_name, ' ', last_name) 
     from patients 
     order by birth_date asc 
     limit 1) as oldest_patient,
     
    (select birth_date 
     from patients 
     order by birth_date asc 
     limit 1) as oldest_birth_date,
     
    (select concat(first_name, ' ', last_name) 
     from patients 
     order by birth_date desc 
     limit 1) as youngest_patient,
     
    (select birth_date 
     from patients 
     order by birth_date desc 
     limit 1) as youngest_birth_date;
     
-- 11. Find doctors who have not treated any patients
select 
     d.first_name, 
     d.last_name
from doctors d
left join admissions a 
	 on d.doctor_id = a.attending_doctor_id
where a.patient_id is null;

-- 12. Find patients who stayed more than 5 days:
select concat(p.first_name,' ',p.last_name) as patients_name, datediff(a.discharge_date,a.admission_date) as days_stayed
from patients p
join admissions a
on p.patient_id = a.patient_id
where datediff(a.discharge_date,a.admission_date) > 5;

     



     

