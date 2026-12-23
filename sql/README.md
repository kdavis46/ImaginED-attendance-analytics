# Reproduce the attendance analysis

Use a fresh PostgreSQL database. Run schema.sql and import the two synthetic tables from the [Power BI model](../dashboard/ImaginED.pbix) as CSV files with headers in the order below. Omit the calculated numeric score. From this folder in psql, run

```sql
\copy programs(program_id,program_name,program_type,start_date,end_date,cost,target_age_group,location) FROM 'programs.csv' CSV HEADER
\copy attendance(attendance_id,student_id,program_id,session_date,status,engagement_score,session_type) FROM 'attendance.csv' CSV HEADER
\i analysis_queries.sql
```

Expected overall row with both grouping labels blank: 897 records, 439 absences, 51.06% attendance and 2.92 mean engagement.
