# DVD Rental PostgreSQL Project 🎬🛠️

This project demonstrates the creation of detailed and summary reports from a PostgreSQL DVD Rental database. The goal is to analyze rental activity and identify the top ten most rented movies.

## Features

- Detailed table of individual rental events (`detailed_rentals`)
- Summary table aggregating total rentals by film (`summary_rentals`)
- User-defined function to extract month/year from timestamps
- Trigger to update summary table automatically after inserts
- Stored procedure to refresh tables
- Sample query to list top 10 most rented movies

## Technologies

- PostgreSQL
- SQL (DDL, DML, Functions, Triggers, Stored Procedures)

## Usage

1. Run `schema.sql` to create tables.
2. Run `functions.sql` to add user-defined functions.
3. Run `triggers.sql` to create triggers.
4. Run `procedures.sql` to create stored procedures.
5. Run `queries.sql` to view top 10 most rented movies.
