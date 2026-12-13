# Run database migrations

![Owner: platform-team](https://img.shields.io/badge/owner-platform--team-57606a)
![Last Updated: 2026-04-22](https://img.shields.io/badge/last%20updated-2026--04--22-informational)

![type: deployment](https://img.shields.io/badge/type-deployment-blue)

![service: api](https://img.shields.io/badge/service-api-0e7490) ![service: postgres](https://img.shields.io/badge/service-postgres-0e7490)

![environment: staging](https://img.shields.io/badge/environment-staging-yellowgreen) ![environment: production](https://img.shields.io/badge/environment-production-yellowgreen)

![tag: database](https://img.shields.io/badge/tag-database-lightgrey) ![tag: migrations](https://img.shields.io/badge/tag-migrations-lightgrey) ![tag: flyway](https://img.shields.io/badge/tag-flyway-lightgrey)

<!-- synonyms: db, schema change, alter table, postgresql, migrate, ddl, table lock, database upgrade -->

## Overview

Apply schema migrations to PostgreSQL before an API release that needs them.

## Prerequisites

- Access: `migrator` database role (password in secret store entry `example-api/db-migrator`)
- Tools: `flyway` 10+

## Pre-deployment Checks

- [ ] A database backup from the last 24 hours exists.
- [ ] The migration ran on staging without errors.
- [ ] Each migration is backward compatible with the running API version.

## Steps

1. Show the pending migrations:
   ```bash
   flyway -configFiles=conf/production.conf info
   ```
   Expected result: new migrations in state `Pending`.
> **Warning:** A migration that locks a large table can block API requests. Run those in the low-traffic window (02:00-04:00 UTC).

2. Apply the migrations:
   ```bash
   flyway -configFiles=conf/production.conf migrate
   ```
   Expected result: `Successfully applied N migrations`.

## Verification

- [ ] `flyway info` shows no `Pending` migrations.
- [ ] API error rate does not change.

## Rollback

See [Roll back a database migration](../rollbacks/rollback-database-migration.md).

## Related

- [Deploy the API to Kubernetes](deploy-api-to-kubernetes.md)

## Changelog
- 2026-04-22: Created migrations runbook
