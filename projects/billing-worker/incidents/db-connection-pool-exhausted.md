# Database connection pool exhausted

![Owner: billing-team](https://img.shields.io/badge/owner-billing--team-57606a)
![Last Updated: 2026-09-01](https://img.shields.io/badge/last%20updated-2026--09--01-informational)

![type: incident](https://img.shields.io/badge/type-incident-8b0000) ![severity: sev2](https://img.shields.io/badge/severity-sev2-orange)

![service: worker](https://img.shields.io/badge/service-worker-0e7490) ![service: postgres](https://img.shields.io/badge/service-postgres-0e7490)

![tag: database](https://img.shields.io/badge/tag-database-lightgrey) ![tag: connections](https://img.shields.io/badge/tag-connections-lightgrey)

<!-- synonyms: db, postgresql, too many clients, max connections, pgbouncer, connection limit, workers stuck -->

## Summary

Workers cannot get a database connection when too many workers run. Each worker opens 10 connections.

## Symptoms

- Error message: `timeout acquiring connection from pool`
- Error message: `FATAL: sorry, too many clients already`

## Impact

Invoices stop. The queue grows.

## Diagnosis

1. Count the connections by application:
   ```sql
   SELECT application_name, count(*) FROM pg_stat_activity GROUP BY 1 ORDER BY 2 DESC;
   ```
   Expected result: `billing-worker` near `max_connections`.

## Resolution

1. Scale the workers down:
   ```bash
   kubectl -n billing scale deploy/worker --replicas=4
   ```
   Expected result: `deployment.apps/worker scaled`.
2. TODO: Move the workers to PgBouncer. Ticket BILL-412.

## Verification

- [ ] Connection count below 80% of `max_connections`.
- [ ] Workers log no pool errors.

## Escalation

Escalate to the billing-team lead.

## Related INC/RITMs

- [INC0040502](https://servicecentral.example.com/ticket/INC0040502): Billing workers too many clients, 2026-08-31

## Related

- Same problem in another project: [example-api](../../example-api/incidents/db-connection-pool-exhausted.md)

## Changelog
- 2026-09-01: Created billing DB pool runbook
