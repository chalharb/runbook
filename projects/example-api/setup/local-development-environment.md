# Set up the local development environment

![Owner: platform-team](https://img.shields.io/badge/owner-platform--team-57606a)
![Last Updated: 2025-05-03](https://img.shields.io/badge/last%20updated-2025--05--03-informational)

![type: setup](https://img.shields.io/badge/type-setup-green)

![service: api](https://img.shields.io/badge/service-api-0e7490) ![service: postgres](https://img.shields.io/badge/service-postgres-0e7490)

![tag: docker](https://img.shields.io/badge/tag-docker-lightgrey) ![tag: onboarding](https://img.shields.io/badge/tag-onboarding-lightgrey)

<!-- synonyms: dev setup, getting started, run locally, docker compose, node.js, localhost, new laptop, onboarding guide -->

## Overview

Run the API and PostgreSQL on your computer for development.

## Prerequisites

- Docker Desktop 4.30+
- Node.js 22
- Access to the `platform/example-api` repository

## Steps

1. Clone the repository:
   ```bash
   git clone https://git.example.com/platform/example-api.git
   ```
2. Start PostgreSQL:
   ```bash
   docker compose up -d postgres
   ```
   Expected result: `Container example-api-postgres-1 Started`.
3. Install packages and start the API:
   ```bash
   npm ci && npm run dev
   ```
   Expected result: `Listening on http://localhost:3000`.

## Configuration

| Setting | Value | Notes |
|---------|-------|-------|
| DATABASE_URL | postgres://dev:dev@localhost:5432/example | Local only |
| LOG_LEVEL | debug |  |

## Verification

- [ ] `curl http://localhost:3000/healthz` returns `{"status":"ok"}`.

## Troubleshooting

| Problem | Fix |
|---------|-----|
| `ECONNREFUSED 127.0.0.1:5432` | PostgreSQL is not running. Run `docker compose up -d postgres`. |
| Port 3000 is in use | Set `PORT=3001`. |

## Related

- [Project README](../README.md)

## Changelog
- 2025-05-03: Created local setup runbook
