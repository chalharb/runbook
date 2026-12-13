# Set up the billing dashboards in Grafana

![Owner: billing-team](https://img.shields.io/badge/owner-billing--team-57606a)
![Last Updated: 2025-02-11](https://img.shields.io/badge/last%20updated-2025--02--11-informational)

![type: setup](https://img.shields.io/badge/type-setup-green)

![service: worker](https://img.shields.io/badge/service-worker-0e7490) ![service: rabbitmq](https://img.shields.io/badge/service-rabbitmq-0e7490)

![tag: monitoring](https://img.shields.io/badge/tag-monitoring-lightgrey) ![tag: grafana](https://img.shields.io/badge/tag-grafana-lightgrey)

<!-- synonyms: monitoring, dashboards, alerts, metrics, prometheus, observability, alert rules -->

## Overview

Import the billing dashboards and alerts into Grafana.

## Prerequisites

- Editor role in Grafana
- The `prometheus` data source exists

## Steps

1. Import the dashboards:
   ```bash
   grafanactl apply -f dashboards/billing/
   ```
   Expected result: `3 dashboards applied`.
2. Import the alert rules:
   ```bash
   grafanactl apply -f alerts/billing.yaml
   ```
   Expected result: `alert rules applied`.

## Configuration

| Setting | Value | Notes |
|---------|-------|-------|
| Folder | Billing |  |

## Verification

- [ ] The "Billing / Queue" dashboard shows data.
- [ ] `RabbitMQQueueDepthHigh` is in the alert list.

## Troubleshooting

| Problem | Fix |
|---------|-----|
| "No data" | Check that the RabbitMQ exporter runs in the `billing` namespace. |

## Related

- N/A

## Changelog
- 2025-02-11: Created dashboard setup runbook
