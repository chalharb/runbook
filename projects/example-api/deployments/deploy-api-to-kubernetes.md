# Deploy the API to Kubernetes

![Owner: platform-team](https://img.shields.io/badge/owner-platform--team-57606a)
![Last Updated: 2026-10-01](https://img.shields.io/badge/last%20updated-2026--10--01-informational)

![type: deployment](https://img.shields.io/badge/type-deployment-blue)

![service: api](https://img.shields.io/badge/service-api-0e7490)

![environment: staging](https://img.shields.io/badge/environment-staging-yellowgreen) ![environment: production](https://img.shields.io/badge/environment-production-yellowgreen)

![tag: helm](https://img.shields.io/badge/tag-helm-lightgrey) ![tag: kubernetes](https://img.shields.io/badge/tag-kubernetes-lightgrey) ![tag: canary](https://img.shields.io/badge/tag-canary-lightgrey)

<!-- synonyms: release, ship, rollout, k8s, helm upgrade, canary release, new version, production deploy, tag release -->

## Overview

Deploy a new API version with Helm. Staging deploys on each merge to `main`. Production deploys when a release tag is pushed.

## Prerequisites

- Access: `deployer` role in the `api` namespace
- Tools: `kubectl` 1.30+, `helm` 3.14+
- Approvals: one approval in the release pull request

## Pre-deployment Checks

- [ ] The CI pipeline for the release tag is green.
- [ ] No open sev1 or sev2 incident for the API.
- [ ] Database migrations for this release are done. See [Run database migrations](run-database-migrations.md).

## Steps

1. Set the version:
   ```bash
   export VERSION=v2.14.0
   ```
2. Deploy the canary (10% of traffic):
   ```bash
   helm upgrade api charts/api -n api --set image.tag=$VERSION --set canary.weight=10 --wait
   ```
   Expected result: `STATUS: deployed`.
3. Watch the error rate in "API / Overview" for 10 minutes. Stop if the error rate is above 1%.
4. Promote to 100%:
   ```bash
   helm upgrade api charts/api -n api --set image.tag=$VERSION --set canary.weight=100 --wait
   ```
   Expected result: `STATUS: deployed`.

## Verification

- [ ] `curl https://api.example.com/healthz` returns `{"status":"ok","version":"v2.14.0"}`.
- [ ] Error rate stays below 1% for 30 minutes.

## Rollback

See [Roll back the API Helm release](../rollbacks/rollback-api-helm-release.md).

## Related

- [Run database migrations](run-database-migrations.md)

## Changelog
- 2026-10-01: Added canary step
- 2026-03-11: Created API deployment runbook
