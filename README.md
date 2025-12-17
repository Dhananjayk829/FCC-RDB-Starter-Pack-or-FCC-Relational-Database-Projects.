# FCC Starter: Build a Celestial Bodies Database

This starter gives you a scaffold to create the **universe** database with tables: **galaxy**, **star**, **planet**, **moon** (+ one extra table).

## Quick Steps
1. In FCC's environment, open a terminal and run:
   ```bash
   psql --username=freecodecamp --dbname=postgres
   ```
2. Create & connect:
   ```sql
   CREATE DATABASE universe;
   \c universe
   ```
3. Use and expand `universe.sql`. When all tests pass, export and submit:
   ```bash
   pg_dump -cC --inserts -U freecodecamp universe > universe.sql
   ```
4. Push `universe.sql` to a **public GitHub repo** and submit the repo URL on FCC.

*Reference: FCC project page explains setup, requirements, and submission.*

