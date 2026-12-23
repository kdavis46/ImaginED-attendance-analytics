# How to read the measures

The 897 records contain 562 distinct attendance IDs. The field named student_id holds program-like labels, so it cannot support a unique student count. The school is the location of the joined program. Use program_id for this join.

The average covers all records, including absences. For a question about engagement among participants, filter to present records first.

```DAX
Attendance Rate =
DIVIDE(
    CALCULATE(COUNTROWS('public attendance'), 'public attendance'[status] = "present"),
    COUNTROWS('public attendance')
)

Avg Engagement Score = AVERAGE('public attendance'[Engagement Score Numeric])
```

The SQL maps bad, needs improvement, fair, good and great to 1 through 5.
