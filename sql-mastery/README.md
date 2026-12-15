# SQL Mastery Lab

A PostgreSQL learning and portfolio workspace for hotel booking analytics, farmer price pipelines, and cohort/experiment analysis.

> **Data notice:** Every CSV row in this repository is simulated teaching data. It does not describe real hotels, farmers, guests, customers, or business performance.

## Quick start

Requirements: PostgreSQL 16+ and `psql`. From the repository root:

```powershell
createdb sql_mastery
psql -d sql_mastery -f sql-mastery/queries/week-01/01_intro.sql
psql -d sql_mastery -f sql-mastery/queries/week-01/02_filter_sort.sql
psql -d sql_mastery -f sql-mastery/queries/week-01/03_aggregates_joins.sql
```

Load a project dataset by running its `schema.sql` from the repository root. Each schema creates tables in its own schema and uses `\copy` with paths relative to the root. Example:

```powershell
psql -d sql_mastery -f sql-mastery/projects/hotel-booking-analytics/schema.sql
psql -d sql_mastery -f sql-mastery/projects/hotel-booking-analytics/analysis.sql
```

Run the database quality checks after loading datasets:

```powershell
psql -d sql_mastery -f sql-mastery/tests/test_data_quality.sql
```

## Repository map

- `docs/learning-log.md` — dated learning record and review prompts.
- `queries/week-01/` — beginner PostgreSQL exercises and worked SQL.
- `datasets/` — simulated CSV files and data dictionary.
- `projects/hotel-booking-analytics/` — occupancy, ADR, RevPAR, channel, and cancellation analysis.
- `projects/farmer-price-pipeline/` — staged CSV load, validation, deduplication, and latest-price analysis.
- `projects/cohort-and-experiment-analysis/` — cohort retention and A/B experiment metrics.
- `tests/qa_20_questions.md` — 20 SQL knowledge Q&As.
- `tests/test_data_quality.sql` — executable checks for row counts, keys, and core data constraints.

## Learning path

Start with `queries/week-01/01_intro.sql`, then answer the questions in `tests/qa_20_questions.md` without reading the answer key first. Keep mistakes and review dates in `docs/learning-log.md`. The SQL intentionally uses explicit columns, stable sort keys, and clear metric denominators.

## Metric definitions

- Occupancy rate = occupied room nights / available room nights for the selected date range.
- ADR = realized room revenue / occupied room nights. In this sample, booking revenue is allocated evenly across booked nights; this is a teaching assumption.
- RevPAR = room revenue / available room nights.
- Cancellation rate = cancelled bookings / all bookings in the selected cohort.
- Cohort retention = cohort members with an activity in a later month / original cohort size.
- Experiment conversion rate = converted assigned users / all users assigned to that experiment arm (intention-to-treat denominator).

All measures are illustrative and depend on the stated sample data and definitions.
