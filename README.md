# Resort Management Database System

A normalized Oracle relational database designed for a wellness resort ("The Old World Inn") offering bed & breakfast stays, spa and wellness services, guided activities, and dining. Built as a team project for CS 325 (Database Design).

> **Team project — 3 members** (Wyatt Simison, Roshan Namgostar, Landon Sacrey). I contributed to both schema design and query development, including table relationships, business-rule constraints, and reporting queries described below.

## The scenario

The resort offers a mix of services that don't fit a single simple model: overnight rooms, day passes, standalone services (massages, saunas, yoga, guided hikes), food and dining, longer-term memberships, and parking — each with different pricing, booking, and transaction behavior. Guests can also have accommodation needs (allergies, assistance requirements) that need to be tracked without cluttering the core guest record.

## Schema design

The database is normalized into **18 tables**, split roughly into:

- **Core entities** — `Guest`, `Employee`, `Building`, `Room`, `Services`, `Food`
- **Contact info** — separated into `Guest_contact_info` / `Employee_contact_info` tables (rather than columns on the core entity) to allow multiple contact methods per person without violating normal form
- **Specialization tables** — `Hotel_room` and `Service_room` extend `Room` for room-type-specific attributes, avoiding a single bloated table with mostly-null columns
- **Transactions** — a general `Transaction` table with type-specific extensions (`Room_transaction`, `Service_transaction`, `Food_transaction`), so each transaction type only carries the fields relevant to it while still supporting unified transaction reporting
- **Guest accommodation** — a dedicated `Accommodation` table tracks allergy/assistance/other needs per guest without adding sparse boolean columns to `Guest` itself
- **Memberships, schedules, and parking** as their own entities with their own lifecycles

All foreign keys and constraints (e.g. `is_member`, `is_allergy` boolean-style checks) are enforced at the database level, not left to application logic.

## Business rules implemented

- Guests can be members or non-members, with membership tracked by join date and duration
- Transactions are split by type (room, service, food) while still rolling up to a unified `Transaction` table for reporting
- Rooms are categorized by building and floor, with hotel rooms and service rooms modeled as distinct specializations
- Guest accommodation needs (allergies, assistance, other) are tracked independently of core guest data

See `business-rules.pdf` for the full specification and `er-model.pdf` for the entity-relationship diagram.

## Example queries

The `queries.sql` file includes reporting and analytical queries against the populated database, for example:
- Total revenue per service, and per employee
- Average guest balance and highest-balance guest lookup
- Transaction counts grouped by type
- Service usage counts per room and per employee
- Filtering guests by membership status and accommodation needs

## Project structure

```
schema.sql          Table definitions, keys, and constraints (start here)
populate.sql         Insert statements with sample data
queries.sql          Reporting/analytical queries against the populated data
show-contents.sql    Quick table-contents dump for verification
business-rules.pdf   Full business rule specification
er-model.pdf         Entity-relationship diagram
scenario.txt         Original project scenario/prompt
```

## Running it

Designed for Oracle SQL (SQL*Plus or similar):

```sql
-- 1. Create all tables, keys, and constraints
start schema.sql

-- 2. Populate with sample data
start populate.sql

-- 3. Run reporting queries
start queries.sql
```

`show-contents.sql` can be run at any point to inspect the current contents of populated tables.
