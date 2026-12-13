# Set up the local development environment

![Owner: storefront-team](https://img.shields.io/badge/owner-storefront--team-57606a)
![Last Updated: 2026-10-10](https://img.shields.io/badge/last%20updated-2026--10--10-informational)

![type: setup](https://img.shields.io/badge/type-setup-green)

![service: web](https://img.shields.io/badge/service-web-0e7490) ![service: redis](https://img.shields.io/badge/service-redis-0e7490)

![tag: docker](https://img.shields.io/badge/tag-docker-lightgrey) ![tag: onboarding](https://img.shields.io/badge/tag-onboarding-lightgrey)

<!-- synonyms: dev setup, getting started, run locally, next.js, docker, localhost, new laptop, onboarding guide -->

## Overview

Run Checkout Web and Redis on your computer.

## Prerequisites

- Node.js 22
- Docker Desktop 4.30+

## Steps

1. Start Redis:
   ```bash
   docker run -d --name redis -p 6379:6379 redis:7
   ```
   Expected result: a container ID.
2. Install packages and start the app:
   ```bash
   npm ci && npm run dev
   ```
   Expected result: `Ready on http://localhost:3000`.

## Configuration

| Setting | Value | Notes |
|---------|-------|-------|
| REDIS_URL | redis://localhost:6379 |  |
| PAYMENT_MODE | sandbox | See payment sandbox setup |

## Verification

- [ ] `http://localhost:3000/cart` loads.

## Troubleshooting

| Problem | Fix |
|---------|-----|
| `ECONNREFUSED 127.0.0.1:6379` | Redis is not running. Run `docker start redis`. |

## Related

- [Set up the payment sandbox](configure-payment-sandbox.md)

## Changelog
- 2026-10-10: Created checkout local setup runbook
