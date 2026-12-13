# Roll back the billing worker

![Owner: billing-team](https://img.shields.io/badge/owner-billing--team-57606a)
![Last Updated: 2026-11-28](https://img.shields.io/badge/last%20updated-2026--11--28-informational)

![type: rollback](https://img.shields.io/badge/type-rollback-purple)

![service: worker](https://img.shields.io/badge/service-worker-0e7490)

![environment: production](https://img.shields.io/badge/environment-production-yellowgreen)

![tag: kubernetes](https://img.shields.io/badge/tag-kubernetes-lightgrey)

<!-- synonyms: revert, undo deploy, k8s, rollout undo, previous version, bad release, worker crash -->

## When to Roll Back

- Workers crash after a deployment.
- Duplicate invoices start after a deployment.

## Prerequisites

- Access: `deployer` role in the `billing` namespace

## Steps

1. Roll back the deployment:
   ```bash
   kubectl -n billing rollout undo deploy/worker
   ```
   Expected result: `deployment.apps/worker rolled back`.
2. Wait for the rollout:
   ```bash
   kubectl -n billing rollout status deploy/worker
   ```
   Expected result: `successfully rolled out`.

## Data Considerations

Messages that the new version processed stay processed. Check for duplicate invoices with the query in [Customers get duplicate invoices](../incidents/duplicate-invoices-sent.md).

## Verification

- [ ] Workers run the old image.
- [ ] No crash loops.

## Communication

Post in #billing and #releases.

## Related

- [Deploy the billing worker](../deployments/deploy-billing-worker.md)

## Changelog
- 2026-11-28: Added duplicate invoice trigger
- 2026-09-01: Created billing worker rollback runbook
