use student_segmentation;
ALTER TABLE survey
  ADD online_difficulty_index DECIMAL(4,2),
  ADD access_index DECIMAL(5,2);
  UPDATE survey SET
  online_difficulty_index =
    (stress_tech_num + focus_num + isolation_num + distraction_num + no_quiet_space_num) / 5,
  access_index =
    100 * (own_laptop_01 + smartphone_data_01 + (internet_reliability - 1) / 4
           + (5 - power_cuts_num) / 4 + (1 - device_shared_01)) / 5
WHERE respondent_id > 0;
SELECT MIN(online_difficulty_index), MAX(online_difficulty_index),
       ROUND(AVG(online_difficulty_index), 2),
       MIN(access_index), MAX(access_index), ROUND(AVG(access_index), 1)
FROM survey;
WITH scored AS (
  SELECT respondent_id, study_use_freq_num, n_platforms, uses_whatsapp,
         NTILE(3) OVER (ORDER BY online_difficulty_index) AS diff_tertile
  FROM survey
)
SELECT CASE diff_tertile WHEN 1 THEN 'Low' WHEN 2 THEN 'Middle' ELSE 'High' END AS difficulty_group,
       COUNT(*) AS n,
       ROUND(AVG(study_use_freq_num), 2) AS avg_study_use,
       ROUND(AVG(n_platforms), 2) AS avg_platforms,
       ROUND(100 * AVG(uses_whatsapp), 1) AS pct_whatsapp
FROM scored
GROUP BY diff_tertile
ORDER BY diff_tertile;