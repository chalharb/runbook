# Roll out a feature behind a flag

![Owner: storefront-team](https://img.shields.io/badge/owner-storefront--team-57606a)
![Last Updated: 2026-05-05](https://img.shields.io/badge/last%20updated-2026--05--05-informational)

![type: deployment](https://img.shields.io/badge/type-deployment-blue)

![service: web](https://img.shields.io/badge/service-web-0e7490)

![environment: production](https://img.shields.io/badge/environment-production-yellowgreen)

![tag: feature-flags](https://img.shields.io/badge/tag-feature--flags-lightgrey) ![tag: canary](https://img.shields.io/badge/tag-canary-lightgrey)

<!-- synonyms: feature toggle, gradual rollout, percentage rollout, a/b test, launch feature, dark launch, enable feature -->

## Overview

Turn on a new checkout feature for a growing share of users.

## Prerequisites

- Access: editor role in the feature flag tool
- The feature code is deployed with the flag off

## Pre-deployment Checks

- [ ] The flag has a kill switch rule.
- [ ] The product owner approved the rollout plan.

## Steps

1. Set the flag to 5% of users.
2. Watch the conversion rate in "Checkout / Funnel" for 1 hour.
3. Go to 25%, then 50%, then 100%. Wait 1 hour between each step.

## Verification

- [ ] Conversion rate does not go down.
- [ ] Error rate does not go up.

## Rollback

See [Turn off a feature flag](../rollbacks/disable-feature-flag.md).

## Related

- N/A

## Changelog
- 2026-05-05: Created feature flag rollout runbook
