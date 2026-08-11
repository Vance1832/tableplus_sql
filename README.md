# Scholarship System Database

## Project purpose

This repository documents a PostgreSQL database for managing a scholarship program. It models student and donor profiles, scholarship offerings, eligibility rules, applications, supporting documents, awards, and payment tracking.

The database was inspected and exported from a local PostgreSQL instance managed with TablePlus. The project contains a portable schema, a sanitized demo-data set, and representative reporting and workflow queries.

## Technology

- **PostgreSQL** stores the relational database.
- **TablePlus** can be used to browse the tables, run `sql/queries.sql`, and inspect query results.

## Database tables

| Table | Purpose |
| --- | --- |
| `student_users` | Student authentication records. |
| `students` | Student profiles and academic information. |
| `donor_users` | Donor authentication records. |
| `donors` | Donor profiles and contact information. |
| `system_users` | Administrative user records. |
| `scholarships` | Scholarships offered by donors. |
| `eligibility_criteria` | GPA, major, and need-based rules for scholarships. |
| `applications` | Student applications for scholarships. |
| `application_documents` | Documents attached to an application. |
| `awards` | Award decisions and disbursement information. |

## Relationships

- A `student_user` has one `student` profile.
- A `donor_user` has one `donor` profile.
- A donor can create many scholarships.
- A scholarship can have many eligibility criteria and applications.
- A student can submit many applications; each student/scholarship pair is unique.
- An application can have many documents and can result in an award.

Foreign keys use cascading deletes for the student, donor, scholarship, and application paths where configured in the exported schema.

## SQL concepts demonstrated

- Normalized relational design and primary/foreign keys
- One-to-one and one-to-many relationships
- Unique constraints, defaults, sequences, and indexes
- `INNER JOIN` and `LEFT JOIN`
- CTEs, conditional aggregation, `GROUP BY`, `HAVING`, and `CASE`
- Filtering with dates, booleans, status fields, and nullable eligibility rules

## Recreate the database

The SQL files contain no connection details, passwords, or real personal contact information. `data.sql` is a sanitized demonstration export: it preserves record shape and relationships while replacing authentication hashes, names, contact details, free-form messages, file paths, payment references, and other potentially sensitive values.

Create a new local database, then run the schema followed by the demo data:

```bash
createdb scholarship_system
psql -d scholarship_system -f sql/schema.sql
psql -d scholarship_system -f sql/data.sql
```

If the database already exists and you intend to recreate it from scratch, choose a new database name or explicitly remove the old database yourself before running these commands.

## Run the example queries

In TablePlus, open the target database, open `sql/queries.sql`, and run the query you need. From the terminal, run all examples with:

```bash
psql -d scholarship_system -f sql/queries.sql
```

The queries are read-only `SELECT` statements. Queries that use `:student_id` or `:application_id` are intended as templates: replace them with an integer ID before executing in TablePlus.

## Screenshots

### Database Structure

![Database Structure](screenshots/database-tables.png)

### Sample Data

![Students Table](screenshots/students-table.png)

### SQL Query and Result

![Query Result](screenshots/query-result.png)

### Aggregate Query

![Analytics Query](screenshots/analytics-query.png)

## Repository layout

```text
.
├── README.md
├── sql/
│   ├── schema.sql
│   ├── data.sql
│   └── queries.sql
└── screenshots/
```

The `screenshots/` directory is reserved for non-sensitive TablePlus screenshots or query-result images.
