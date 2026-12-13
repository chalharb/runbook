# Give a new engineer access

![Owner: platform-team](https://img.shields.io/badge/owner-platform--team-57606a)
![Last Updated: 2026-09-09](https://img.shields.io/badge/last%20updated-2026--09--09-informational)

![type: setup](https://img.shields.io/badge/type-setup-green)

![service: api](https://img.shields.io/badge/service-api-0e7490)

![tag: onboarding](https://img.shields.io/badge/tag-onboarding-lightgrey) ![tag: access](https://img.shields.io/badge/tag-access-lightgrey) ![tag: rbac](https://img.shields.io/badge/tag-rbac-lightgrey)

<!-- synonyms: permissions, kubectl access, on-call setup, pagerduty, new hire, join team, identity provider, forbidden error -->

## Overview

Give a new platform-team engineer the access they need for on-call.

## Prerequisites

- Admin role in the identity provider
- The engineer has a company account

## Steps

1. Add the engineer to the group `platform-team` in the identity provider.
2. Check the Kubernetes access:
   ```bash
   kubectl auth can-i get pods -n api --as=<email>
   ```
   Expected result: `yes`.
3. Add the engineer to the PagerDuty schedule "example-api" as a shadow.

## Configuration

| Setting | Value | Notes |
|---------|-------|-------|
| Group | platform-team | Gives `deployer` role |
| PagerDuty role | Responder |  |

## Verification

- [ ] The engineer can run `kubectl get pods -n api`.
- [ ] The engineer is on the PagerDuty shadow schedule.

## Troubleshooting

| Problem | Fix |
|---------|-----|
| `Forbidden` from kubectl | Group sync takes up to 1 hour. Wait, then try again. |

## Related

- [Local development environment](local-development-environment.md)

## Changelog
- 2026-09-09: Added PagerDuty step
- 2026-01-15: Created access runbook
