---
title: Database connection pool exhausted
project: example-api
type: incident
severity: sev2
services: [api, postgres]
tags: [database, latency, 5xx]
owner: platform-team
last_reviewed: 2026-12-13
---

# Database connection pool exhausted

## Summary

The API cannot get a database connection because all connections in the pool are in use. Requests wait, then fail.

## Symptoms

- Alert: `ApiHighErrorRate`
- Error message: `timeout acquiring connection from pool`
- User-visible effect: slow pages, then HTTP 503 errors.

## Impact

All API endpoints that read or write the database.

## Diagnosis

1. Count the active connections:
   ```sql
   SELECT state, count(*) FROM pg_stat_activity GROUP BY state;
   ```
   Expected result: many rows in `idle in transaction` or `active` near the pool maximum.

## Resolution

> **Warning:** The next step stops the queries of real users.

1. Stop sessions that are `idle in transaction` for more than 5 minutes:
   ```sql
   SELECT pg_terminate_backend(pid) FROM pg_stat_activity
   WHERE state = 'idle in transaction' AND now() - state_change > interval '5 minutes';
   ```
2. TODO: Which deployment or job caused the leak? Link the fix.

## Verification

- [ ] `ApiHighErrorRate` alert is resolved.
- [ ] Active connections are below 70% of the pool maximum.

## Escalation

TODO: Escalate to whom if errors continue for more than 15 minutes?

## Related

- TODO
