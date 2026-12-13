# Checkout Web

![Owner: storefront-team](https://img.shields.io/badge/owner-storefront--team-57606a)

**Repository:** https://git.example.com/storefront/checkout-web

## Overview

The web checkout. It is a Next.js application behind a CDN. It keeps sessions in Redis and calls a payment provider. Test data for the runbook skills and agent. The systems, commands and contacts are not real.

## Services

| Service | Purpose | Dashboard |
|---------|---------|-----------|
| web | Next.js frontend | https://grafana.example.com/d/checkout |
| redis | Session store | https://grafana.example.com/d/redis |
| cdn | Static assets and cache | CDN provider console |

## Environments

| Environment | URL | Notes |
|-------------|-----|-------|
| staging | https://checkout.staging.example.com |  |
| production | https://checkout.example.com |  |

## Contacts and Escalation

| Role | Contact |
|------|---------|
| On-call | #storefront-oncall (Slack) |
| Owner team | storefront-team |
