# Deploy the billing worker

![Owner: billing-team](https://img.shields.io/badge/owner-billing--team-57606a)
![Last Updated: 2026-09-01](https://img.shields.io/badge/last%20updated-2026--09--01-informational)

![type: deployment](https://img.shields.io/badge/type-deployment-blue)

![service: worker](https://img.shields.io/badge/service-worker-0e7490)

![environment: production](https://img.shields.io/badge/environment-production-yellowgreen)

![tag: kubernetes](https://img.shields.io/badge/tag-kubernetes-lightgrey) ![tag: python](https://img.shields.io/badge/tag-python-lightgrey)

<!-- synonyms: release, ship, k8s, new version, worker update, rollout, image update -->

## Overview

Deploy a new worker version. The old workers finish their current message before they stop.

## Prerequisites

- Access: `deployer` role in the `billing` namespace
- Tools: `kubectl` 1.30+

## Pre-deployment Checks

- [ ] Queue depth is below 1000.
- [ ] Not in the month-end billing run (last 2 days of the month).

## Steps

1. Set the new image:
   ```bash
   kubectl -n billing set image deploy/worker worker=registry.example.com/billing-worker:<version>
   ```
   Expected result: `image updated`.
2. Wait for the rollout:
   ```bash
   kubectl -n billing rollout status deploy/worker --timeout=10m
   ```
   Expected result: `successfully rolled out`.

## Verification

- [ ] Workers log `consumer started`.
- [ ] Queue depth does not grow.

## Rollback

See [Roll back the billing worker](../rollbacks/rollback-billing-worker.md).

## Related

- N/A

## Changelog
- 2026-09-01: Created billing worker deployment runbook
