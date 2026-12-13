# Replay the dead letter queue

![Owner: billing-team](https://img.shields.io/badge/owner-billing--team-57606a)
![Last Updated: 2026-06-14](https://img.shields.io/badge/last%20updated-2026--06--14-informational)

![type: rollback](https://img.shields.io/badge/type-rollback-purple)

![service: rabbitmq](https://img.shields.io/badge/service-rabbitmq-0e7490) ![service: worker](https://img.shields.io/badge/service-worker-0e7490)

![environment: production](https://img.shields.io/badge/environment-production-yellowgreen)

![tag: queue](https://img.shields.io/badge/tag-queue-lightgrey) ![tag: dead-letter](https://img.shields.io/badge/tag-dead--letter-lightgrey) ![tag: rabbitmq](https://img.shields.io/badge/tag-rabbitmq-lightgrey)

<!-- synonyms: dlq, failed messages, requeue, reprocess, retry messages, amqp, poison messages -->

## When to Roll Back

- After a rollback, messages that failed in the bad version are in `invoices.dlq` and must run again.

## Prerequisites

- Access: RabbitMQ management UI, `billing-admin` user

## Steps

> **Warning:** Replay only after the fix is deployed. Otherwise the messages fail again.

1. Move the messages back to the main queue:
   ```bash
   rabbitmqadmin -u billing-admin publish-from-dlq --source invoices.dlq --target invoices
   ```
   Expected result: a count of moved messages.

## Data Considerations

Each replayed message can create an invoice. Check for duplicates after the replay.

## Verification

- [ ] `invoices.dlq` is empty.
- [ ] No new messages in the dead letter queue for 30 minutes.

## Communication

Post the number of replayed messages in #billing.

## Related

- [Invoice queue backlog grows](../incidents/invoice-queue-backlog.md)

## Changelog
- 2026-06-14: Created DLQ replay runbook
