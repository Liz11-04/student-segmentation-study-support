use student_segmentation;
-- Counts for T9
SELECT CASE WHEN comfort_agree_num >= 4 THEN '3-Agree'
            WHEN comfort_agree_num = 3 THEN '2-Neutral'
            ELSE '1-Disagree' END AS comfort_group,
       SUM(college_digital_tools_01) AS yes_n,
       COUNT(*) - SUM(college_digital_tools_01) AS no_n,
       COUNT(*) AS n,
       ROUND(100 * AVG(college_digital_tools_01), 1) AS pct_yes
FROM survey
GROUP BY comfort_group
ORDER BY comfort_group;
-- T9 Chi square test
WITH counts AS (
  SELECT CASE WHEN comfort_agree_num >= 4 THEN '3-Agree'
              WHEN comfort_agree_num = 3 THEN '2-Neutral'
              ELSE '1-Disagree' END AS comfort_group,
         SUM(college_digital_tools_01) AS yes_n,
         COUNT(*) - SUM(college_digital_tools_01) AS no_n
  FROM survey
  GROUP BY 1
),
totals AS (
  SELECT SUM(yes_n) AS yes_t, SUM(no_n) AS no_t, SUM(yes_n + no_n) AS n_t FROM counts
)
SELECT ROUND(SUM(
         POW(c.yes_n - (c.yes_n + c.no_n) * t.yes_t / t.n_t, 2) / ((c.yes_n + c.no_n) * t.yes_t / t.n_t)
       + POW(c.no_n  - (c.yes_n + c.no_n) * t.no_t  / t.n_t, 2) / ((c.yes_n + c.no_n) * t.no_t  / t.n_t)
       ), 3) AS chi_square
FROM counts c CROSS JOIN totals t;
-- T4 Mann Whitney U test
WITH ranked AS (
  SELECT residence, access_index,
         RANK() OVER (ORDER BY access_index) AS rnk,
         COUNT(*) OVER (PARTITION BY access_index) AS tie_size
  FROM survey
  WHERE residence IN ('Rural', 'Urban')
),
avg_ranked AS (
  SELECT residence, rnk + (tie_size - 1) / 2 AS avg_rank FROM ranked
)
SELECT residence,
       COUNT(*) AS n,
       SUM(avg_rank) AS rank_sum,
       SUM(avg_rank) - COUNT(*) * (COUNT(*) + 1) / 2 AS u_stat
FROM avg_ranked
GROUP BY residence;