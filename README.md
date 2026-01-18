# BookMyShow Database Design Assignment

## Problem Statement
Design a database schema for a movie ticket booking platform similar to BookMyShow.
The system should allow users to view all shows running in a theatre for the next 7 days
along with their show timings.

---

## Entities Identified
- Theatre
- Screen
- Movie
- Show
- Show Timing

---

## Database Design
The database is designed following normalization rules:
- 1NF: Atomic values, no repeating groups
- 2NF: No partial dependency
- 3NF: No transitive dependency
- BCNF: Every determinant is a candidate key

---

## Tables
- `theatre`
- `screen`
- `movie`
- `show_details`
- `show_timing`

---

## Files Description
- `schema.sql` : Contains CREATE TABLE statements
- `sample_data.sql` : Contains sample INSERT statements
- `queries.sql` : Contains SQL query for P2

---

## P2 Query
The query lists all shows on a given date at a given theatre along with their timings.

---

## How to Run
1. Execute `schema.sql`
2. Execute `sample_data.sql`
3. Execute `queries.sql`

Tested on MySQL Database.
