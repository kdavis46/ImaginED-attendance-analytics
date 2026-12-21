# School attendance and engagement

**[Karl Davis · All 10 projects](https://github.com/kdavis46/karithru-agentic-system/tree/main/portfolio)**  
[Ellie Receptionist](https://github.com/kdavis46/karithru-agentic-system/tree/main/portfolio/ellie) · [AI Research Workflow](https://github.com/kdavis46/karithru-agentic-system/tree/main/portfolio/research) · [n8n Waitlist](https://github.com/kdavis46/karithru-agentic-system/tree/main/portfolio/waitlist) · [Zayis Business Tools](https://github.com/kdavis46/karithru-agentic-system/tree/main/portfolio/zayis)

[View dashboard](dashboard/ImaginED%20Dashboard.pdf) · [Power BI source](dashboard/ImaginED.pbix) · [SQL](sql/)

**Where should a program director look first when participation drops?** This project uses synthetic records to compare attendance and engagement across schools and programs. The source data was prepared with Mockaroo and spreadsheets, modeled in PostgreSQL and analyzed in Power BI with DAX.

## Results and interpretation

The sample shows approximately **51% attendance**, **49% absence** and a **2.92 average engagement score**. The relationship between engagement and attendance varies across programs. Check the scoring scale and sample size before ranking sites.

## How to investigate

1. Start with a school and reporting period. Count attendance records by status and inspect missing or unexpected values.
2. Join attendance to programs by program ID and programs to schools by school ID. Confirm that the joins preserve the attendance count.
3. Compare programs within the same school and period. Show attendance counts beside rates so small groups remain visible.
4. Review low-attendance, high-engagement programs with coordinators. Ask about schedule conflicts and access before changing the curriculum.

Attendance records describe participation opportunities. They do not establish the number of distinct students or the causal effect of a program.
