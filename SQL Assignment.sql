USE practice_db;

SELECT *
FROM patients;

SELECT name,age
from patients;

SELECT name,Gender
FROM patients
where Gender = 'female';

SELECT name,speciality
from doctors;

SELECT name,status
from appointments
where status = 'confirmed';

SELECT name,age
from patients
where age >40;

SELECT name,state
from doctors
where state = 'Abia';

SELECT name,state
from patients
where state IN('kano','ogun');

SELECT name,age
FROM patients
ORDER BY age DESC;

SELECT appointment_id,status 
FROM appointments
where status = 'pending';

SELECT COUNT(distinct first_name) AS total_students
From students;

SELECT AVG (age) AS avg_age
FROM students;

SELECT MIN(age) AS min_age,
MAX(age) AS max_age
FROM students;


SELECT department,
	   COUNT(*) AS num_students,
       AVG(age)  AS avg_age,
       MIN(age)  AS youngest
FROM Students
GROUP BY department
HAVING count(*) > 1;

SELECT department,
AVG(age) AS avg_age
FROM students
GROUP BY department
HAVING AVG(age) > 21;

SELECT first_name,
       age,
CASE 
        WHEN age < 21 THEN 'Under 21'
        WHEN age BETWEEN 21 AND 22 THEN 'Early 20s'
        ELSE 'Older'
        END AS age_group
        FROM Students;
        
        SELECT department,
        COUNT(CASE WHEN age >= 22 THEN 1 END) AS 'Above 22',
        COUNT(CASE WHEN age < 22 THEN 2 END) AS 'below 22'
        FROM students 
        GROUP BY department;
        
        
        SELECT COUNT(patient_id) AS total_patient
        FROM Patients;
	
        SELECT gender,
        COUNT( 'male' 'female') AS total_gender
        FROM patients
        GROUP BY gender;
        
        SELECT AVG(age) AS avg_age
        FROM patients;
        
        SELECT MIN(age) AS avg_age 
        FROM patients;
        
        SELECT MAX(age) AS avg_max
        FROM patients;
        
        SELECT name, COUNT('doctor_id' 'state') AS total_doctor
        FROM doctors 
        GROUP BY state;
        
        SELECT COUNT(status) AS total_st
        FROM appointments
        GROUP BY status;
        
        SELECT COUNT(status) AS total_con
        FROM appointments
        WHERE status = 'confirmed';
        
        SELECT gender,
        AVG (age) AS avg_age
        FROM patients
        WHERE gender ='female';
        
        SELECT COUNT(state) AS each_st
        FROM patients
        GROUP BY state;
        
        SELECT 
        p.name AS patients_name,
        d.name AS doctors_name,
        a.date
        FROM appointments a
        JOIN patients p ON a.patient_id = p.patient_id
        JOIN doctors d ON a.doctor_id = d. doctor_id;
        
        SELECT 
        p.name,
        d.speciality
        FROM appointments a
        JOIN patients p ON a.patient_id = p.patient_id
        JOIN doctors d ON a.doctor_id = d.doctor_id
        WHERE a.Status ='confirmed';
        
        SELECT 
        P.name AS patient_name,
        a.date AS appointment_date
        FROM patients p
        LEFT JOIN appointments a ON p.patient_id = a.patient_id;
        
        SELECT 
        d.name AS doctor_name,
        a.date AS doc_appointment
        FROM doctors d
        LEFT JOIN appointments a ON d.doctor_id = a.doctor_id;
        
        SELECT
        a.appointment_id AS app_id,
        d.name AS doc_name
        FROM doctors d
        RIGHT JOIN appointments a
        ON d.doctor_id = a.doctor_id;
        
        -- writing a sub querry
        SELECT name,age
        FROM patients
        WHERE age > (SELECT AVG(age)
        FROM Patients);
        
        -- find the oldest patient in the hospital 
        SELECT name,age
        FROM patients
        WHERE age = (SELECT max(age)
        FROM patients);
        
        -- find all patients who have booked an appointment 
        SELECT name
        FROM patients
        WHERE patient_id IN (SELECT patient_id
        FROM appointments);
        
        -- find all patients who never booked an appointment
        
        SELECT name 
        FROM patients
        WHERE patient_id NOT IN ( SELECT patient_id
        FROM appointments);
        
        -- find all doctors with more appointment than the average doctor
        SELECT doctor_id,
        COUNT(*) AS totalappointments
        FROM appointments
        GROUP BY doctor_id
        HAVING COUNT(*) > (SELECT AVG (appointmentcount)
                      FROM (SELECT COUNT(*) AS appointmentcount
                      FROM appointments 
                      GROUP BY doctor_id) AS doctorstatus);
        
        
        -- display all confirmed appointments(how to write a CTE )
        WITH Confirmedappointments AS
        (SELECT *
        FROM appointments 
        WHERE status = 'confirmed')
        
        SELECT *
        FROM Confirmedappointments;
        
        -- create a CTE containing all patients above 40
        WITH patientage AS
        (SELECT *
        FROM patients 
        WHERE age > 40)
        
        SELECT *
        FROM patientage;
        