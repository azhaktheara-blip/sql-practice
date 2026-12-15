# SQL Knowledge Check — 20 Questions and Answers

Try all questions before reading the answer under each one. Project data is simulated.

## Questions

1. What is the difference between a database, a DBMS, and SQL?
2. In a relational table, what do a row and a column represent?
3. Why is a stable ID usually a better primary key than a person's name?
4. Does a SELECT query guarantee row order if it has no ORDER BY?
5. What does NOT NULL prevent, and how does NULL differ from an empty string?
6. Write a query that returns booking ID and status for checked-out hotel bookings, newest check-in first.
7. What is the difference between WHERE and HAVING?
8. Why can joining two one-to-many tables before aggregating inflate totals?
9. When should you use LEFT JOIN instead of INNER JOIN?
10. What does COUNT(*) count compared with COUNT(column_name)?
11. What is a foreign key for?
12. What is the purpose of a CTE?
13. What is the difference between ROW_NUMBER and RANK when values tie?
14. In the hotel project, why is check-out treated as exclusive when counting nights?
15. Define occupancy rate, ADR, and RevPAR using their denominators.
16. Why does the farmer pipeline use ROW_NUMBER for deduplication?
17. Why should a price comparison include product, unit, date, and currency?
18. What is an experiment's intention-to-treat denominator?
19. Why can cohort retention be misleading if the cohort definition or activity event is unclear?
20. Name two data-quality checks that should run after loading a CSV.

## Answer key

1. A database stores organized data; a DBMS manages it; SQL is a language used to query and change it.
2. A row is one record; a column is one named attribute shared by records in that table.
3. Names can repeat or change; a stable unique ID identifies one record consistently.
4. No. Use ORDER BY and include a tie-breaker when deterministic ordering matters.
5. NOT NULL forbids a missing/null value. NULL means unknown or absent; an empty string is a present text value with zero characters.
6. `SELECT booking_id, status FROM hotel_analytics.bookings WHERE status = 'checked_out' ORDER BY check_in DESC, booking_id;`
7. WHERE filters rows before grouping; HAVING filters groups after aggregation.
8. A row from one table can match multiple rows in the other, duplicating measures before SUM/COUNT. Aggregate at the right grain or pre-aggregate first.
9. Use LEFT JOIN when every row from the left-side entity must remain, even with no match on the right (for example, properties with no bookings).
10. COUNT(*) counts rows. COUNT(column) counts only rows where that expression is not NULL.
11. It enforces that a referenced value exists in the parent table, preserving referential integrity.
12. A CTE names a query result for use in a larger statement, making multi-step logic easier to read and compose.
13. ROW_NUMBER assigns a unique sequential number; RANK gives ties the same rank and leaves gaps after ties. DENSE_RANK ties without gaps.
14. A stay from check-in through the night before check-out uses the date difference; the check-out date is not another occupied night.
15. Occupancy = occupied room nights / available room nights. ADR = room revenue / occupied room nights. RevPAR = room revenue / available room nights.
16. It assigns a deterministic order within each defined business key so one record can be retained consistently.
17. Prices are only comparable when they refer to the same item/unit and compatible time/currency; otherwise differences may be unit or FX effects.
18. All users randomized/assigned to an arm, including those without a conversion event.
19. Different cohort start rules or activity definitions change membership and the apparent rate; definitions must be stated and consistent.
20. Examples: required-column null checks, primary/business-key duplicate checks, valid foreign-key checks, allowed-value checks, nonnegative price checks, and expected row counts.
