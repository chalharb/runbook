# Example API

![Owner: platform-team](https://img.shields.io/badge/owner-platform--team-57606a)

**Repository:** https://git.example.com/platform/example-api

## Overview

A REST API for orders and customers. It runs on Kubernetes and stores data in PostgreSQL. Test data for the runbook skills and agent. The systems, commands and contacts are not real.

## Services

| Service | Purpose | Dashboard |
|---------|---------|-----------|
| api | HTTP API (Node.js) | https://grafana.example.com/d/api |
| postgres | Main database | https://grafana.example.com/d/postgres |

## Environments

| Environment | URL | Notes |
|-------------|-----|-------|
| staging | https://api.staging.example.com | Deployed on each merge to main |
| production | https://api.example.com | Deployed by release tag |

## Contacts and Escalation

| Role | Contact |
|------|---------|
| On-call | #platform-oncall (Slack), PagerDuty service "example-api" |
| Owner team | platform-team |
