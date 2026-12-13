# Roll back a Checkout Web release

![Owner: storefront-team](https://img.shields.io/badge/owner-storefront--team-57606a)
![Last Updated: 2026-02-02](https://img.shields.io/badge/last%20updated-2026--02--02-informational)

![type: rollback](https://img.shields.io/badge/type-rollback-purple)

![service: web](https://img.shields.io/badge/service-web-0e7490) ![service: cdn](https://img.shields.io/badge/service-cdn-0e7490)

![environment: production](https://img.shields.io/badge/environment-production-yellowgreen)

![tag: nextjs](https://img.shields.io/badge/tag-nextjs-lightgrey) ![tag: cdn](https://img.shields.io/badge/tag-cdn-lightgrey)

<!-- synonyms: revert, undo deploy, previous version, frontend rollback, bad release, conversion drop, downgrade -->

## When to Roll Back

- Checkout conversion drops more than 10% after a deployment.
- Error rate above 2% after a deployment.

## Prerequisites

- Access: `storefront-deployer` role

## Steps

1. Deploy the last good tag:
   ```bash
   ci run deploy-checkout --env production --ref <last-good-tag>
   ```
   Expected result: `Pipeline started`.
2. Purge the CDN cache:
   ```bash
   cdnctl purge --zone checkout --path "/_next/*"
   ```
   Expected result: `Purge request accepted`.

## Data Considerations

No database. Sessions in Redis stay valid.

## Verification

- [ ] The build ID on the CDN matches the old tag.
- [ ] A test order completes.

## Communication

Post in #releases and #storefront.

## Related

- [Deploy Checkout Web](../deployments/deploy-checkout-web.md)

## Changelog
- 2026-02-02: Created checkout rollback runbook
