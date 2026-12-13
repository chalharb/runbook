# Billing Worker

![Owner: billing-team](https://img.shields.io/badge/owner-billing--team-57606a)

**Repository:** https://git.example.com/billing/billing-worker

## Overview

Python workers that create invoices from a RabbitMQ queue and store them in PostgreSQL. Test data for the runbook skills and agent. The systems, commands and contacts are not real.

## Services

| Service | Purpose | Dashboard |
|---------|---------|-----------|
| worker | Invoice workers (Python) | https://grafana.example.com/d/billing |
| rabbitmq | Job queue | https://grafana.example.com/d/rabbitmq |
| postgres | Billing database | https://grafana.example.com/d/postgres-billing |

## Environments

| Environment | URL | Notes |
|-------------|-----|-------|
| production | n/a (no HTTP) | Runs on Kubernetes, namespace `billing` |

## Contacts and Escalation

| Role | Contact |
|------|---------|
| On-call | #billing-oncall (Slack) |
| Owner team | billing-team |
