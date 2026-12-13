# Run the month-end billing run

![Owner: billing-team](https://img.shields.io/badge/owner-billing--team-57606a)
![Last Updated: 2025-01-30](https://img.shields.io/badge/last%20updated-2025--01--30-informational)

![type: deployment](https://img.shields.io/badge/type-deployment-blue)

![service: worker](https://img.shields.io/badge/service-worker-0e7490) ![service: postgres](https://img.shields.io/badge/service-postgres-0e7490) ![service: rabbitmq](https://img.shields.io/badge/service-rabbitmq-0e7490)

![environment: production](https://img.shields.io/badge/environment-production-yellowgreen)

![tag: billing](https://img.shields.io/badge/tag-billing-lightgrey) ![tag: batch](https://img.shields.io/badge/tag-batch-lightgrey) ![tag: month-end](https://img.shields.io/badge/tag-month--end-lightgrey)

<!-- synonyms: monthly invoices, billing cycle, end of month, batch job, invoice run, finance close -->

## Overview

Start the job that creates all monthly invoices. It runs on the first day of each month.

## Prerequisites

- Access: `deployer` role in the `billing` namespace
- Approval: finance sign-off in #billing

## Pre-deployment Checks

- [ ] All usage data for the month is imported.
- [ ] Workers are scaled to 10 replicas.

## Steps

1. Start the job:
   ```bash
   kubectl -n billing create job month-end-$(date +%Y%m) --from=cronjob/month-end
   ```
   Expected result: `job.batch/month-end-... created`.
2. Watch the queue in the "Billing / Queue" dashboard until it is empty.

## Verification

- [ ] The invoice count matches the finance report.

## Rollback

There is no rollback for sent invoices. Stop the job with `kubectl -n billing delete job <name>` and ask finance.

## Related

- N/A

## Changelog
- 2025-01-30: Created month-end run runbook
