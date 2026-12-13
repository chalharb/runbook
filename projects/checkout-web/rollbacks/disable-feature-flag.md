# Turn off a feature flag

![Owner: storefront-team](https://img.shields.io/badge/owner-storefront--team-57606a)
![Last Updated: 2026-08-30](https://img.shields.io/badge/last%20updated-2026--08--30-informational)

![type: rollback](https://img.shields.io/badge/type-rollback-purple)

![service: web](https://img.shields.io/badge/service-web-0e7490)

![environment: production](https://img.shields.io/badge/environment-production-yellowgreen)

![tag: feature-flags](https://img.shields.io/badge/tag-feature--flags-lightgrey) ![tag: kill-switch](https://img.shields.io/badge/tag-kill--switch-lightgrey)

<!-- synonyms: kill switch, feature toggle off, disable feature, turn off, backup payment provider, emergency off -->

## When to Roll Back

- A new feature causes errors or a conversion drop.
- The payment provider has an outage and the backup provider is needed.

## Prerequisites

- Access: editor role in the feature flag tool

## Steps

1. Turn off the flag:
   ```bash
   flagctl set <flag-key> --env production --off
   ```
   Expected result: `Flag <flag-key> is now OFF`.
2. Check that the change reached the clients. The flag tool shows "Last evaluated" within 1 minute.

## Data Considerations

None. Flags change behavior only.

## Verification

- [ ] The feature is not shown in production.
- [ ] Error rate is back to normal.

## Communication

Tell the product owner and post in #storefront.

## Related

- [Roll out a feature behind a flag](../deployments/feature-flag-rollout.md)

## Changelog
- 2026-08-30: Added backup payment provider flag
- 2026-05-05: Created flag kill switch runbook
