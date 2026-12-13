# Database connection pool exhausted

![Owner: platform-team](https://img.shields.io/badge/owner-platform--team-57606a)
![Last Updated: 2026-12-12](https://img.shields.io/badge/last%20updated-2026--12--12-informational)

![type: incident](https://img.shields.io/badge/type-incident-8b0000) ![severity: sev2](https://img.shields.io/badge/severity-sev2-orange)

![service: api](https://img.shields.io/badge/service-api-0e7490) ![service: postgres](https://img.shields.io/badge/service-postgres-0e7490)

![tag: database](https://img.shields.io/badge/tag-database-lightgrey) ![tag: latency](https://img.shields.io/badge/tag-latency-lightgrey) ![tag: 5xx](https://img.shields.io/badge/tag-5xx-lightgrey)

<!-- synonyms: db, postgresql, too many connections, max connections, idle in transaction, connection leak, api slow, 503 errors, pool timeout, database hang -->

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

## Related INC/RITMs

- TODO

## Related

- TODO

## Changelog
- 2026-12-12: Updated idle transactions query
- 2026-08-15: Created DB connection runbook