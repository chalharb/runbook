# Roll back the API Helm release

![Owner: platform-team](https://img.shields.io/badge/owner-platform--team-57606a)
![Last Updated: 2026-10-01](https://img.shields.io/badge/last%20updated-2026--10--01-informational)

![type: rollback](https://img.shields.io/badge/type-rollback-purple)

![service: api](https://img.shields.io/badge/service-api-0e7490)

![environment: staging](https://img.shields.io/badge/environment-staging-yellowgreen) ![environment: production](https://img.shields.io/badge/environment-production-yellowgreen)

![tag: helm](https://img.shields.io/badge/tag-helm-lightgrey) ![tag: kubernetes](https://img.shields.io/badge/tag-kubernetes-lightgrey)

<!-- synonyms: revert, undo deploy, k8s, helm rollback, previous version, bad release, downgrade, canary rollback -->

## When to Roll Back

- Error rate above 1% for 5 minutes after a deployment.
- p95 latency above 800 ms after a deployment.
- Pods in `CrashLoopBackOff` after a deployment.

## Prerequisites

- Access: `deployer` role in the `api` namespace
- Tools: `helm` 3.14+

## Steps

1. Show the release history:
   ```bash
   helm history api -n api --max 5
   ```
   Expected result: a list of revisions. Note the last good revision.
2. Roll back to the last good revision:
   ```bash
   helm rollback api <revision> -n api --wait
   ```
   Expected result: `Rollback was a success!`.

## Data Considerations

A Helm rollback does not revert database migrations. If the release ran migrations, check that the old version works with the new schema. If not, see [Roll back a database migration](rollback-database-migration.md).

## Verification

- [ ] `curl https://api.example.com/healthz` shows the old version.
- [ ] Error rate is back to normal.

## Communication

Post in #releases: the version, the reason and the incident link.

## Related

- [Deploy the API to Kubernetes](../deployments/deploy-api-to-kubernetes.md)

## Changelog
- 2026-10-01: Added canary rollback
- 2026-03-11: Created API rollback runbook
