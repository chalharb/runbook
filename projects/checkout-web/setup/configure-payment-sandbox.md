# Set up the payment sandbox

![Owner: storefront-team](https://img.shields.io/badge/owner-storefront--team-57606a)
![Last Updated: 2026-10-10](https://img.shields.io/badge/last%20updated-2026--10--10-informational)

![type: setup](https://img.shields.io/badge/type-setup-green)

![service: web](https://img.shields.io/badge/service-web-0e7490)

![tag: payments](https://img.shields.io/badge/tag-payments-lightgrey) ![tag: sandbox](https://img.shields.io/badge/tag-sandbox-lightgrey)

<!-- synonyms: test payments, sandbox api key, test card, payment test mode, staging payments, 401 unauthorized -->

## Overview

Use the payment provider sandbox for local tests, so no real money moves.

## Prerequisites

- A sandbox account from the storefront-team lead

## Steps

1. Get the sandbox API key from the secret store entry `checkout-web/payment-sandbox-key`.
2. Put it in `.env.local` as `PAYMENT_API_KEY`.
3. Restart the app.

## Configuration

| Setting | Value | Notes |
|---------|-------|-------|
| PAYMENT_MODE | sandbox |  |
| PAYMENT_API_KEY | from the secret store | Never commit it |

## Verification

- [ ] A test card payment completes in the sandbox dashboard.

## Troubleshooting

| Problem | Fix |
|---------|-----|
| `401 Unauthorized` | The key is for production. Use the sandbox key. |

## Related

- [Local development environment](local-development-environment.md)

## Changelog
- 2026-10-10: Created payment sandbox runbook
