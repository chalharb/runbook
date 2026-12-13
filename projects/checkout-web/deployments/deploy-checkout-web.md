# Deploy Checkout Web

![Owner: storefront-team](https://img.shields.io/badge/owner-storefront--team-57606a)
![Last Updated: 2026-11-20](https://img.shields.io/badge/last%20updated-2026--11--20-informational)

![type: deployment](https://img.shields.io/badge/type-deployment-blue)

![service: web](https://img.shields.io/badge/service-web-0e7490) ![service: cdn](https://img.shields.io/badge/service-cdn-0e7490)

![environment: staging](https://img.shields.io/badge/environment-staging-yellowgreen) ![environment: production](https://img.shields.io/badge/environment-production-yellowgreen)

![tag: nextjs](https://img.shields.io/badge/tag-nextjs-lightgrey) ![tag: cdn](https://img.shields.io/badge/tag-cdn-lightgrey)

<!-- synonyms: release, ship, frontend deploy, next.js, cache purge, website release, production deploy -->

## Overview

Build and deploy the Next.js application, then purge the CDN.

## Prerequisites

- Access: `storefront-deployer` role
- Tools: `node` 22, `cdnctl`

## Pre-deployment Checks

- [ ] End-to-end checkout tests pass on staging.
- [ ] No change freeze is active.

## Steps

1. Start the deployment pipeline:
   ```bash
   ci run deploy-checkout --env production --ref v5.3.0
   ```
   Expected result: `Pipeline started`.
2. Wait until the pipeline is green.
3. Purge the CDN cache:
   ```bash
   cdnctl purge --zone checkout --path "/_next/*"
   ```
   Expected result: `Purge request accepted`.

## Verification

- [ ] A test order in production completes.
- [ ] No `ChunkLoadError` in the error tracker.

## Rollback

See [Roll back a Checkout Web release](../rollbacks/rollback-checkout-web-release.md).

## Related

- [CDN serves old JavaScript](../incidents/cdn-serves-stale-assets.md)

## Changelog
- 2026-11-20: Added CDN purge step
- 2026-02-02: Created checkout deployment runbook
