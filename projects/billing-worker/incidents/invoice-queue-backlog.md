# Invoice queue backlog grows

![Owner: billing-team](https://img.shields.io/badge/owner-billing--team-57606a)
![Last Updated: 2026-09-01](https://img.shields.io/badge/last%20updated-2026--09--01-informational)

![type: incident](https://img.shields.io/badge/type-incident-8b0000) ![severity: sev3](https://img.shields.io/badge/severity-sev3-yellow)

![service: rabbitmq](https://img.shields.io/badge/service-rabbitmq-0e7490) ![service: worker](https://img.shields.io/badge/service-worker-0e7490)

![tag: queue](https://img.shields.io/badge/tag-queue-lightgrey) ![tag: backlog](https://img.shields.io/badge/tag-backlog-lightgrey) ![tag: rabbitmq](https://img.shields.io/badge/tag-rabbitmq-lightgrey)

<!-- synonyms: queue lag, slow invoices, late invoices, message backlog, amqp, consumers, scale workers, queue depth -->

## Summary

Workers process invoices slower than they arrive. The queue grows and invoices are late.

## Symptoms

- Alert: `RabbitMQQueueDepthHigh` on queue `invoices`
- User-visible effect: customers get invoices hours late.

## Impact

Invoices are late. No data loss.

## Diagnosis

1. Check the queue depth and consumer count:
   ```bash
   rabbitmqctl list_queues name messages consumers | grep invoices
   ```
   Expected result: many messages, few consumers.
2. Check the worker logs for errors:
   ```bash
   kubectl -n billing logs deploy/worker --tail=100
   ```

## Resolution

1. Scale the workers:
   ```bash
   kubectl -n billing scale deploy/worker --replicas=10
   ```
   Expected result: `deployment.apps/worker scaled`.
2. If the workers log `timeout acquiring connection from pool`, see [Database connection pool exhausted](db-connection-pool-exhausted.md).

## Verification

- [ ] Queue depth goes down for 15 minutes.

## Escalation

Escalate to the billing-team lead if the queue is still above 10000 after 1 hour.

## Related INC/RITMs

- [INC0040501](https://servicecentral.example.com/ticket/INC0040501): Invoices 6 hours late, 2026-08-31

## Related

- [Database connection pool exhausted](db-connection-pool-exhausted.md)

## Changelog
- 2026-09-01: Created queue backlog runbook
