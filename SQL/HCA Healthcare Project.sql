CREATE DATABASE hca_patient_experience;
USE hca_patient_experience;

SELECT COUNT(*)
FROM hcahps_hospital;

SELECT COUNT(*)
FROM hospital_general_information;

SHOW TABLES;

USE hca_patient_experience;
CREATE TABLE hcahps_local_import (
    Facility_ID TEXT,
    Facility_Name TEXT,
    Address TEXT,
    City_Town TEXT,
    State TEXT,
    ZIP_Code TEXT,
    County_Parish TEXT,
    Telephone_Number TEXT,
    HCAHPS_Measure_ID TEXT,
    HCAHPS_Question TEXT,
    HCAHPS_Answer_Description TEXT,
    Patient_Survey_Star_Rating TEXT,
    Star_Rating_Footnote TEXT,
    HCAHPS_Answer_Percent TEXT,
    Answer_Percent_Footnote TEXT,
    HCAHPS_Linear_Mean_Value TEXT,
    Completed_Surveys TEXT,
    Completed_Surveys_Footnote TEXT,
    Survey_Response_Rate_Percent TEXT,
    Response_Rate_Footnote TEXT,
    Start_Date TEXT,
    End_Date TEXT
);



SELECT
    Facility_ID,
    HCAHPS_Measure_ID,
    HCAHPS_Question,
    HCAHPS_Answer_Description,
    Patient_Survey_Star_Rating
FROM hcahps_local_import
WHERE Facility_ID = '10016'
AND HCAHPS_Measure_ID = 'H_CARE_STAY_Y_D_P';
SELECT COUNT(*) FROM hcahps_local_import;

SHOW VARIABLES LIKE 'port';