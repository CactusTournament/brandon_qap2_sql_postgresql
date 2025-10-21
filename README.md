# SQL Assignment — University & Online Store Systems

A compact collection of PostgreSQL scripts for two design problems: a University course enrollment system and an Online Store inventory & orders system. Designed for running in pgAdmin 4 or any PostgreSQL client.

## Quick start
- Requirements: PostgreSQL (recommended 13+) and pgAdmin 4 (or psql).
- Workflow: open each `.sql` file in a new query window and run sections in order:
    1. CREATE tables  
    2. INSERT data  
    3. Run SELECT / UPDATE / DELETE queries

## Repo layout
- problem-1/
    - queries.sql — schema, inserts, and required queries for University system
- problem-2/
    - queries.sql — schema, inserts, and required queries for Online Store

## Conventions
- Each `queries.sql` contains clearly separated sections (CREATE → INSERT → QUERIES).
- Run scripts file-by-file to avoid dependency or ordering issues.
- Use transactions or savepoints if you want to safely re-run sections.

## Testing / tips
- Use pgAdmin’s query tool to run blocks; enable messages/log to see execution results.
- If re-running CREATE statements, DROP existing objects first or wrap in IF NOT EXISTS checks.
- Verify data with SELECT queries before running UPDATE/DELETE.

Author: Brandon Maloney  
Date: October 21, 2025