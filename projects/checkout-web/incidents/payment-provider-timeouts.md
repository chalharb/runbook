# Payment provider requests time out

![Owner: storefront-team](https://img.shields.io/badge/owner-storefront--team-57606a)
![Last Updated: 2026-08-30](https://img.shields.io/badge/last%20updated-2026--08--30-informational)

![type: incident](https://img.shields.io/badge/type-incident-8b0000) ![severity: sev1](https://img.shields.io/badge/severity-sev1-red)

![service: web](https://img.shields.io/badge/service-web-0e7490)

![tag: payments](https://img.shields.io/badge/tag-payments-lightgrey) ![tag: timeout](https://img.shields.io/badge/tag-timeout-lightgrey) ![tag: third-party](https://img.shields.io/badge/tag-third--party-lightgrey)

<!-- synonyms: payment failed, cannot pay, card declined, psp, gateway timeout, etimedout, checkout down, orders failing, third party outage -->

## Summary

Calls to the payment provider time out. Users cannot pay.

## Symptoms

- Alert: `PaymentErrorRateHigh`
- Error message: `ETIMEDOUT` from `payments.provider.example.com`
- User-visible effect: "Payment failed, please try again".

## Impact

No orders can complete. This is a full checkout outage.

## Diagnosis

1. Check the provider status page. If it shows an incident, the cause is the provider.
2. Check the error rate by error code in the "Checkout / Payments" dashboard.
   Expected result: most errors are `ETIMEDOUT`.

## Resolution

1. If the provider has an incident, turn on the backup provider with the feature flag `payments.use_backup_provider`. See [Turn off a feature flag](../rollbacks/disable-feature-flag.md) for the flag tool.
2. Post the provider incident link in #incidents.
3. TODO: Ask finance which backup provider fees apply.

## Verification

- [ ] `PaymentErrorRateHigh` is resolved.
- [ ] Test order in production completes.

## Escalation

This is sev1. Page the storefront-team lead and the payments account manager.

## Related INC/RITMs

- [RITM0015408](https://servicecentral.example.com/ticket/RITM0015408): Contract for backup payment provider, 2026-09-03
- [INC0039951](https://servicecentral.example.com/ticket/INC0039951): Payments fail with timeout, 2026-08-29

## Related

- [Turn off a feature flag](../rollbacks/disable-feature-flag.md)

## Changelog
- 2026-08-30: Created payment timeout runbook
