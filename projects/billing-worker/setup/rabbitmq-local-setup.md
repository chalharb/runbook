# Set up RabbitMQ for local development

![Owner: billing-team](https://img.shields.io/badge/owner-billing--team-57606a)
![Last Updated: 2026-09-01](https://img.shields.io/badge/last%20updated-2026--09--01-informational)

![type: setup](https://img.shields.io/badge/type-setup-green)

![service: rabbitmq](https://img.shields.io/badge/service-rabbitmq-0e7490) ![service: worker](https://img.shields.io/badge/service-worker-0e7490)

![tag: docker](https://img.shields.io/badge/tag-docker-lightgrey) ![tag: onboarding](https://img.shields.io/badge/tag-onboarding-lightgrey) ![tag: rabbitmq](https://img.shields.io/badge/tag-rabbitmq-lightgrey)

<!-- synonyms: amqp, message queue, dev setup, run locally, docker, python worker, management ui, getting started -->

## Overview

Run RabbitMQ and one worker on your computer.

## Prerequisites

- Docker Desktop 4.30+
- Python 3.12

## Steps

1. Start RabbitMQ:
   ```bash
   docker run -d --name rabbitmq -p 5672:5672 -p 15672:15672 rabbitmq:3-management
   ```
   Expected result: a container ID.
2. Create the queues:
   ```bash
   python scripts/declare_queues.py
   ```
   Expected result: `declared invoices, invoices.dlq`.
3. Start a worker:
   ```bash
   python -m billing_worker
   ```
   Expected result: `consumer started`.

## Configuration

| Setting | Value | Notes |
|---------|-------|-------|
| AMQP_URL | amqp://guest:guest@localhost:5672 | Local only |

## Verification

- [ ] The management UI at `http://localhost:15672` shows 1 consumer on `invoices`.

## Troubleshooting

| Problem | Fix |
|---------|-----|
| `ConnectionRefusedError` | RabbitMQ is still starting. Wait 20 seconds. |

## Related

- N/A

## Changelog
- 2026-09-01: Created RabbitMQ local setup runbook
