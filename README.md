# Jungle Library

An Oracle database for a library: members, employees, books, borrowing, payments and member inquiries. It has 17 tables in third normal form, 3 triggers, 5 views and 10 reporting queries.

## Data model

```mermaid
%%{init: {"theme": "base", "themeVariables": {"primaryColor": "#0B1B33", "primaryTextColor": "#F0F6FC", "primaryBorderColor": "#58A6FF", "lineColor": "#58A6FF", "tertiaryColor": "#071225"}}}%%
erDiagram
    PERSON ||--o{ PERSON_PHONE : has
    PERSON ||--o| EMPLOYEE : "can be"
    PERSON ||--o| LIBRARY_CARD : "can hold"
    PERSON ||--o{ BORROWING_RECORD : borrows
    PERSON ||--o{ BOOK_COMMENT : writes
    EMPLOYEE ||--o{ RECEPTIONIST_TRAINING : "gives or gets"
    EMPLOYEE ||--o{ CATALOGING_WORK : logs
    EMPLOYEE ||--o{ BORROWING_RECORD : "checks out"
    EMPLOYEE ||--o{ MEMBER_INQUIRY : answers
    LIBRARY_CARD ||--o{ GUEST_LOG : "brings guests"
    LIBRARY_CARD ||--o{ CARD_PROMOTION : gets
    LIBRARY_CARD ||--o{ MEMBER_INQUIRY : asks
    PROMOTION ||--o{ CARD_PROMOTION : "applies to"
    PUBLISHER ||--o{ BOOK : publishes
    BOOK ||--o{ BOOK_AUTHOR : "written by"
    AUTHOR ||--o{ BOOK_AUTHOR : writes
    BOOK ||--o{ BORROWING_RECORD : "borrowed in"
    BOOK ||--o{ BOOK_COMMENT : reviewed
    PAYMENT |o--o{ BORROWING_RECORD : "pays for"
```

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
