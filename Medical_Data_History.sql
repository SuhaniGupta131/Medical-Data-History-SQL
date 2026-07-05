USE project_medical_data_history;

SHOW TABLES;

DESC patients;
DESC admissions;
DESC doctors;
DESC province_names;

-- Show first name, last name, and gender of male patients.
SELECT first_name, last_name, gender
FROM patients
WHERE gender = 'M';

-- Show patients who do not have allergies.
SELECT first_name, last_name
FROM patients
WHERE allergies IS NULL;

-- first name of patients that start with the letter 'C'.
SELECT first_name
FROM patients
WHERE first_name LIKE 'C%';

-- Show patients with weight between 100 and 120.
SELECT first_name, last_name
FROM patients
WHERE weight BETWEEN 100 AND 120;

-- Replace NULL allergies with 'NKA'.
SELECT patient_id,
first_name,
last_name,
IFNULL(allergies, 'NKA') AS allergies
FROM patients;

-- Display full name in one column.
SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM patients;

-- Show patient names with province names.
SELECT p.first_name,
       p.last_name,
       pr.province_name
FROM patients p
JOIN province_names pr
ON p.province_id = pr.province_id;

-- Count patients born in 2010.
SELECT COUNT(*) AS total_patients
FROM patients
WHERE YEAR(birth_date) = 2010;

-- Find tallest patient.
SELECT first_name, last_name, height
FROM patients
WHERE height = (
    SELECT MAX(height)
    FROM patients
);

-- Show records for specific patient IDs.
SELECT *
FROM patients
WHERE patient_id IN (1,45,534,879,1000);

-- Total number of admissions.
SELECT COUNT(*) AS total_admissions
FROM admissions;

-- Admissions and discharge on same day.
SELECT *
FROM admissions
WHERE admission_date = discharge_date;

-- Total admissions for patient 579.
SELECT COUNT(*) AS total_admissions
FROM admissions
WHERE patient_id = 579;

-- Unique cities in province NS.
SELECT DISTINCT city
FROM patients
WHERE province_id = 'NS';

-- Patients with height >160 and weight >70.
SELECT first_name, last_name, birth_date
FROM patients
WHERE height > 160
AND weight > 70;

-- Unique birth years ascending.
SELECT DISTINCT YEAR(birth_date) AS birth_year
FROM patients
ORDER BY birth_year ASC;

-- Unique first names appearing once.
SELECT first_name
FROM patients
GROUP BY first_name
HAVING COUNT(first_name) = 1;

-- Names starting and ending with s.
SELECT patient_id, first_name
FROM patients
WHERE first_name LIKE 's%s'
AND LENGTH(first_name) >= 6;

-- Patients diagnosed with Dementia.
SELECT p.patient_id,
       p.first_name,
       p.last_name
FROM patients p
JOIN admissions a
ON p.patient_id = a.patient_id
WHERE a.diagnosis = 'Dementia';

-- Order names by length then alphabetically.
SELECT first_name
FROM patients
ORDER BY LENGTH(first_name), first_name;

-- Count male and female patients.
SELECT
SUM(gender = 'M') AS male_count,
SUM(gender = 'F') AS female_count
FROM patients;

-- Patients admitted multiple times for same diagnosis.
SELECT patient_id,
       diagnosis
FROM admissions
GROUP BY patient_id, diagnosis
HAVING COUNT(*) > 1;

-- City-wise patient count.
SELECT city,
       COUNT(*) AS total_patients
FROM patients
GROUP BY city
ORDER BY total_patients DESC, city ASC;

-- Display patients and doctors together.
SELECT first_name,
       last_name,
       'Patient' AS role
FROM patients

UNION

SELECT first_name,
       last_name,
       'Doctor' AS role
FROM doctors;

-- Show allergies ordered by popularity.
SELECT allergies,
       COUNT(*) AS total
FROM patients
WHERE allergies IS NOT NULL
GROUP BY allergies
ORDER BY total DESC;

-- Patients born in 1970s.
SELECT first_name,
       last_name,
       birth_date
FROM patients
WHERE YEAR(birth_date) BETWEEN 1970 AND 1979
ORDER BY birth_date;

-- Display formatted full name.
SELECT CONCAT(
       UPPER(last_name),
       ',',
       LOWER(first_name)
       ) AS full_name
FROM patients
ORDER BY first_name DESC;

-- Province-wise height sum >= 7000.
SELECT province_id,
       SUM(height) AS total_height
FROM patients
GROUP BY province_id
HAVING SUM(height) >= 7000;

-- Difference between max and min weight.
SELECT MAX(weight) - MIN(weight) AS weight_difference
FROM patients
WHERE last_name = 'Maroni';

-- Admissions count by day.
SELECT DAY(admission_date) AS day_of_month,
       COUNT(*) AS total_admissions
FROM admissions
GROUP BY DAY(admission_date)
ORDER BY total_admissions DESC;

-- Patients grouped by weight.
SELECT FLOOR(weight/10)*10 AS weight_group,
       COUNT(*) AS total_patients
FROM patients
GROUP BY weight_group
ORDER BY weight_group DESC;

-- Show obesity status.
SELECT patient_id,
       weight,
       height,
       CASE
           WHEN weight / POWER(height/100,2) >= 30 THEN 1
           ELSE 0
       END AS isObese
FROM patients;

-- Epilepsy patients treated by doctor Lisa.
SELECT p.patient_id,
       p.first_name,
       p.last_name,
       d.specialty
FROM patients p
JOIN admissions a
ON p.patient_id = a.patient_id
JOIN doctors d
ON a.attending_doctor_id = d.doctor_id
WHERE a.diagnosis = 'Epilepsy'
AND d.first_name = 'Lisa';