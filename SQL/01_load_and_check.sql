create database student_segmentation;
use student_segmentation;
CREATE TABLE survey (
  respondent_id INT PRIMARY KEY,
  submitted_at VARCHAR(30),
  age INT,
  gender VARCHAR(40),
  level_ug_pg VARCHAR(5),
  year_of_study VARCHAR(20),
  field VARCHAR(40),
  first_gen VARCHAR(3),
  residence VARCHAR(20),
  own_laptop VARCHAR(3),
  smartphone_data VARCHAR(3),
  internet_reliability TINYINT,
  power_cuts VARCHAR(15),
  device_shared VARCHAR(3),
  engagement_2020 TINYINT,
  stress_tech_stmt VARCHAR(25),
  focus_stmt VARCHAR(25),
  isolation_stmt VARCHAR(25),
  distraction_stmt VARCHAR(25),
  no_quiet_space_stmt VARCHAR(25),
  platforms_raw VARCHAR(255),
  study_use_freq VARCHAR(15),
  collab_helps_stmt TINYINT,
  comfort_digital_stmt TINYINT,
  offline_satisfaction TINYINT,
  dropout_consider VARCHAR(3),
  college_digital_tools VARCHAR(3),
  uses_whatsapp TINYINT, uses_instagram TINYINT, uses_telegram TINYINT,
  uses_youtube TINYINT, uses_other TINYINT, n_platforms TINYINT,
  stress_tech_num TINYINT, focus_num TINYINT, isolation_num TINYINT,
  distraction_num TINYINT, no_quiet_space_num TINYINT,
  collab_agree_num TINYINT, comfort_agree_num TINYINT,
  power_cuts_num TINYINT, study_use_freq_num TINYINT,
  first_gen_01 TINYINT, own_laptop_01 TINYINT, smartphone_data_01 TINYINT,
  device_shared_01 TINYINT, dropout_consider_01 TINYINT, college_digital_tools_01 TINYINT,
  uses_ai_tools TINYINT,
  gender_analysis VARCHAR(15)
);
select * from survey;
TRUNCATE TABLE survey;
SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/survey_clean.csv'
INTO TABLE student_segmentation.survey
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM survey;
select residence, count(*)
from survey
group by residence;
SELECT stress_tech_stmt, stress_tech_num, COUNT(*)
  FROM survey GROUP BY stress_tech_stmt, stress_tech_num;
  SELECT comfort_digital_stmt, comfort_agree_num, COUNT(*)
  FROM survey GROUP BY comfort_digital_stmt, comfort_agree_num;
  SELECT SUM(uses_whatsapp), SUM(uses_instagram), SUM(uses_telegram),
       SUM(uses_youtube), SUM(uses_other), SUM(uses_ai_tools) FROM survey;
-- check that Excel and SQL data matches. Detailed tables created in Excel
SELECT residence, COUNT(*) AS n,
       ROUND(100*COUNT(*)/(SELECT COUNT(*) FROM survey),1) AS pct
FROM survey GROUP BY residence ORDER BY n DESC;
