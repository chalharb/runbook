# CDN serves old JavaScript after a deployment

![Owner: storefront-team](https://img.shields.io/badge/owner-storefront--team-57606a)
![Last Updated: 2025-03-18](https://img.shields.io/badge/last%20updated-2025--03--18-informational)

![type: incident](https://img.shields.io/badge/type-incident-8b0000) ![severity: sev3](https://img.shields.io/badge/severity-sev3-yellow)

![service: cdn](https://img.shields.io/badge/service-cdn-0e7490) ![service: web](https://img.shields.io/badge/service-web-0e7490)

![tag: cdn](https://img.shields.io/badge/tag-cdn-lightgrey) ![tag: cache](https://img.shields.io/badge/tag-cache-lightgrey) ![tag: javascript](https://img.shields.io/badge/tag-javascript-lightgrey)

<!-- synonyms: cache, chunkloaderror, old version, button not working, purge, cache invalidation, js not loading, static files, hard refresh -->

## Summary

After a deployment, the CDN serves old JavaScript files. The page loads but buttons do not work.

## Symptoms

- Error message in the browser console: `ChunkLoadError: Loading chunk 42 failed`
- User-visible effect: "Pay now" button does nothing.

## Impact

Some users cannot complete checkout until they reload.

## Diagnosis

1. Compare the build ID on the origin and on the CDN:
   ```bash
   curl -s https://checkout.example.com/_next/BUILD_ID; curl -s https://origin.checkout.example.com/_next/BUILD_ID
   ```
   Expected result: different values.

## Resolution

1. Purge the CDN cache for `/_next/*`:
   ```bash
   cdnctl purge --zone checkout --path "/_next/*"
   ```
   Expected result: `Purge request accepted`.

## Verification

- [ ] Both build IDs are the same.
- [ ] No `ChunkLoadError` in the browser error tracker for 15 minutes.

## Escalation

Escalate to the storefront-team lead if the purge fails.

## Related INC/RITMs

- [INC0024467](https://servicecentral.example.com/ticket/INC0024467): Pay now button does nothing after release, 2025-03-17

## Related

- [Deploy Checkout Web](../deployments/deploy-checkout-web.md)

## Changelog
- 2025-03-18: Created stale assets runbook
