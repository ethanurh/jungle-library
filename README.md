# Jungle Library

An Oracle database for a library: members, employees, books, borrowing, payments and member inquiries. It has 17 tables in third normal form, 3 triggers, 5 views and 10 reporting queries.

## Data model

![Diagram of the 17 tables and how they connect](data_model.svg)

A fork marks the "many" side: one person can have many borrowing records. A line with no fork is one-to-one.

Employees and members share one `Person` table, so someone can be both without storing their details twice.

## Rules the database enforces

| Rule | How |
|---|---|
| Employees are at least 18 on their start date | Trigger |
| Only a library supervisor can train a receptionist | Trigger |
| Only gold members can bring guests | Trigger |
| One library card per person | Unique constraint |
| A cataloging manager works on one category a day | Composite primary key |
| Ratings run from 1 to 5, and due dates can't come before issue dates | Check constraints |

## Run it

Run the files in order in Oracle SQL Developer or any Oracle SQL tool:

| File | What it does |
|---|---|
| `01_tables.sql` | Creates the 17 tables, dropping any earlier copy first |
| `02_triggers.sql` | Adds the 3 triggers |
| `03_sample_data.sql` | Loads made-up people, real book titles and 24 borrowing records |
| `04_views.sql` | Creates the 5 views |
| `05_queries.sql` | Runs the 10 queries |

The sample dates move up to the current month when you load them, so the "past year" queries keep working.

With the sample data, Q8, Q9 and the `BestRatingPublisher` view return no rows. Nothing in this small data set meets their thresholds.

## About

Course project for Database Systems at UT Dallas, Spring 2026.
