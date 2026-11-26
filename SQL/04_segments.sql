USE student_segmentation;
CREATE TABLE segment_centers (
  cluster_no INT PRIMARY KEY,
  z_use DOUBLE, z_platforms DOUBLE, z_comfort DOUBLE, z_collab DOUBLE, z_tools DOUBLE
);
INSERT INTO segment_centers VALUES
  (1, 0.0, 0.0, 0.0, 0.0, 0.0),
  (2, 0.0, 0.0, 0.0, 0.0, 0.0),
  (3, 0.0, 0.0, 0.0, 0.0, 0.0),
  (4, 0.0, 0.0, 0.0, 0.0, 0.0);
  CREATE VIEW segment_assign AS
WITH stats AS (
  SELECT respondent_id,
    (study_use_freq_num - AVG(study_use_freq_num) OVER ()) / STDDEV_SAMP(study_use_freq_num) OVER () AS z_use,
    (n_platforms - AVG(n_platforms) OVER ()) / STDDEV_SAMP(n_platforms) OVER () AS z_platforms,
    (comfort_agree_num - AVG(comfort_agree_num) OVER ()) / STDDEV_SAMP(comfort_agree_num) OVER () AS z_comfort,
    (collab_agree_num - AVG(collab_agree_num) OVER ()) / STDDEV_SAMP(collab_agree_num) OVER () AS z_collab,
    (college_digital_tools_01 - AVG(college_digital_tools_01) OVER ()) / STDDEV_SAMP(college_digital_tools_01) OVER () AS z_tools
  FROM survey
),
dist AS (
  SELECT s.respondent_id, c.cluster_no,
    SQRT(POW(s.z_use - c.z_use, 2) + POW(s.z_platforms - c.z_platforms, 2) + POW(s.z_comfort - c.z_comfort, 2)
       + POW(s.z_collab - c.z_collab, 2) + POW(s.z_tools - c.z_tools, 2)) AS d
  FROM stats s CROSS JOIN segment_centers c
),
ranked AS (
  SELECT respondent_id, cluster_no,
         ROW_NUMBER() OVER (PARTITION BY respondent_id ORDER BY d) AS rn
  FROM dist
)
SELECT respondent_id, cluster_no FROM ranked WHERE rn = 1;
SELECT cluster_no, COUNT(*) AS n,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct
FROM segment_assign
GROUP BY cluster_no
ORDER BY cluster_no;
WITH profile AS (
  SELECT a.cluster_no,
         COUNT(*) AS n,
         AVG(s.study_use_freq_num) AS avg_use,
         AVG(s.n_platforms) AS avg_platforms,
         AVG(s.comfort_agree_num) AS avg_comfort,
         AVG(s.collab_agree_num) AS avg_collab,
         AVG(s.college_digital_tools_01) AS share_tools,
         AVG(s.access_index) AS avg_access,
         AVG(s.online_difficulty_index) AS avg_difficulty,
         AVG(s.dropout_consider_01) AS share_dropout_recall
  FROM segment_assign a
  JOIN survey s ON s.respondent_id = a.respondent_id
  GROUP BY a.cluster_no
),
scored AS (
  SELECT *,
    100 * ((avg_use - 1) / 4 + avg_platforms / 4 + (avg_comfort - 1) / 4
         + (avg_collab - 1) / 4 + share_tools) / 5 AS readiness,
    100 * ((1 - avg_access / 100) + (avg_difficulty - 1) / 4 + share_dropout_recall) / 3 AS need
  FROM profile
)
SELECT cluster_no, n,
       ROUND(100 * n / SUM(n) OVER (), 1) AS pct_of_sample,
       ROUND(avg_use, 2) AS avg_use, ROUND(avg_comfort, 2) AS avg_comfort,
       ROUND(100 * share_tools, 1) AS pct_tools,
       ROUND(avg_access, 1) AS avg_access,
       ROUND(100 * share_dropout_recall, 1) AS pct_dropout_recall,
       ROUND(readiness, 1) AS readiness, ROUND(need, 1) AS need,
       RANK() OVER (ORDER BY readiness DESC) AS readiness_rank
FROM scored
ORDER BY cluster_no;