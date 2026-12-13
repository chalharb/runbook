# Customers get duplicate invoices

![Owner: billing-team](https://img.shields.io/badge/owner-billing--team-57606a)
![Last Updated: 2026-12-05](https://img.shields.io/badge/last%20updated-2026--12--05-informational)

![type: incident](https://img.shields.io/badge/type-incident-8b0000) ![severity: sev1](https://img.shields.io/badge/severity-sev1-red)

![service: worker](https://img.shields.io/badge/service-worker-0e7490) ![service: rabbitmq](https://img.shields.io/badge/service-rabbitmq-0e7490)

![tag: invoices](https://img.shields.io/badge/tag-invoices-lightgrey) ![tag: duplicates](https://img.shields.io/badge/tag-duplicates-lightgrey) ![tag: idempotency](https://img.shields.io/badge/tag-idempotency-lightgrey)

<!-- synonyms: double invoice, charged twice, duplicate email, idempotency key, redelivery, ack, message redelivered, billing error -->

## Summary

A worker crashes after it sends the invoice email but before it acknowledges the message. RabbitMQ delivers the message again, and the customer gets 2 invoices.

## Symptoms

- Support tickets: "I was charged twice"
- Log line: `invoice.sent` 2 times with the same `invoice_id`

## Impact

Customers think they are charged 2 times. Trust and support load.

## Diagnosis

1. Find duplicates in the last 24 hours:
   ```sql
   SELECT invoice_id, count(*) FROM invoice_emails WHERE sent_at > now() - interval '1 day' GROUP BY 1 HAVING count(*) > 1;
   ```
   Expected result: a list of duplicate invoice IDs.

## Resolution

> **Warning:** Do not refund anything. Duplicates are emails, not charges. Confirm with finance first.

1. Stop the workers: `kubectl -n billing scale deploy/worker --replicas=0`.
2. Give the list of duplicate invoice IDs to support, so they can contact the customers.
3. TODO: Deploy the idempotency fix (BILL-430), then scale the workers up.

## Verification

- [ ] No new duplicates for 1 hour after the workers restart.

## Escalation

This is sev1. Page the billing-team lead and tell finance at once.

## Related INC/RITMs

- [RITM0016022](https://servicecentral.example.com/ticket/RITM0016022): Support macro for duplicate invoice emails, 2026-11-28
- [INC0043190](https://servicecentral.example.com/ticket/INC0043190): Customers report duplicate invoices, 2026-11-27

## Related

- [Roll back the billing worker](../rollbacks/rollback-billing-worker.md)

## Changelog
- 2026-12-05: Added dedupe query
- 2026-11-28: Created duplicate invoice runbook
