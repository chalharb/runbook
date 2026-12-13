# Roll back a database migration

![Owner: platform-team](https://img.shields.io/badge/owner-platform--team-57606a)
![Last Updated: 2026-04-22](https://img.shields.io/badge/last%20updated-2026--04--22-informational)

![type: rollback](https://img.shields.io/badge/type-rollback-purple)

![service: postgres](https://img.shields.io/badge/service-postgres-0e7490)

![environment: production](https://img.shields.io/badge/environment-production-yellowgreen)

![tag: database](https://img.shields.io/badge/tag-database-lightgrey) ![tag: migrations](https://img.shields.io/badge/tag-migrations-lightgrey) ![tag: flyway](https://img.shields.io/badge/tag-flyway-lightgrey)

<!-- synonyms: db, revert schema, undo migration, flyway undo, postgresql, column does not exist, relation does not exist, restore backup -->

## When to Roll Back

- A migration fails halfway.
- The API fails with `column does not exist` or `relation does not exist` after a migration.

## Prerequisites

- Access: `migrator` database role
- Tools: `flyway` 10+, `psql`

## Steps

> **Warning:** An undo migration can delete data. Take a backup first.

1. Take a backup:
   ```bash
   pg_dump -Fc -h db.example.com -U migrator example > backup-$(date +%F).dump
   ```
   Expected result: a `.dump` file.
2. Run the undo migration:
   ```bash
   flyway -configFiles=conf/production.conf undo
   ```
   Expected result: `Successfully undid migration`.

## Data Considerations

Undo migrations drop new columns and tables. Data written to them after the migration is lost.

## Verification

- [ ] `flyway info` shows the expected version.
- [ ] API errors stop.

## Communication

Post in #releases and #platform-oncall.

## Related

- [Run database migrations](../deployments/run-database-migrations.md)

## Changelog
- 2026-04-22: Created migration rollback runbook
