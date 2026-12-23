-- Each row represents one attendance record. Program locations are schools here.
WITH sessions AS (
    SELECT a.*, p.location, p.program_name,
           CASE lower(a.engagement_score)
             WHEN 'bad' THEN 1 WHEN 'needs improvement' THEN 2
             WHEN 'fair' THEN 3 WHEN 'good' THEN 4 WHEN 'great' THEN 5
           END AS score
    FROM attendance a LEFT JOIN programs p USING (program_id)
)
SELECT location AS school, program_name, COUNT(*) AS records,
       COUNT(*) FILTER (WHERE lower(status) = 'absent') AS absences,
       ROUND(100.0 * COUNT(*) FILTER (WHERE lower(status) = 'present') / COUNT(*), 2) AS attendance_pct,
       COUNT(score) AS scored, ROUND(AVG(score), 2) AS mean_engagement
FROM sessions
GROUP BY GROUPING SETS ((location), (program_name), ())
ORDER BY records DESC, school, program_name;

SELECT status, COUNT(*) AS records, COUNT(DISTINCT attendance_id) AS distinct_ids
FROM attendance GROUP BY status ORDER BY status;
