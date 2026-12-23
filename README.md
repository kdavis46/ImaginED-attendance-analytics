# School attendance and engagement

[View dashboard](dashboard/ImaginED%20Dashboard.pdf) · [Power BI source](dashboard/ImaginED.pbix) · [SQL](sql/)

**Where should a program director look first when participation drops?** This project uses synthetic records to compare attendance and engagement across schools and programs. The source data was prepared with Mockaroo and spreadsheets, modeled in PostgreSQL and analyzed in Power BI with DAX.

![Program attendance and engagement](preview.jpg)

## Results and interpretation

The sample shows approximately **51% attendance**, **49% absence** and a **2.92 average engagement score**. The relationship between engagement and attendance varies across programs. Check the scoring scale and sample size before ranking sites.

Of 897 synthetic records, 458 show attendance and 439 show absence. Hapeville has the largest absence count (60 of 107). Review scheduling there first. The program join preserves all 897 rows across nine schools.

[Metric definitions and data limitations](documentation/dashboard_metrics.md) · [Reproduce the SQL](sql/README.md)

## How to investigate

1. Start with a school and reporting period. Count attendance records by status and inspect missing or unexpected values.
2. Join attendance to programs by program ID and use `programs.location` for the school. Confirm that the joins preserve the attendance count.
3. Compare programs within the same school and period. Show attendance counts beside rates so small groups remain visible.
4. Review low-attendance, high-engagement programs with coordinators. Ask about schedule conflicts and access before changing the curriculum.

Attendance records describe participation opportunities. They do not establish the number of distinct students or the causal effect of a program.
