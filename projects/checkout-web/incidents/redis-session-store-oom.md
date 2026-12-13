# Redis session store out of memory

![Owner: storefront-team](https://img.shields.io/badge/owner-storefront--team-57606a)
![Last Updated: 2026-12-13](https://img.shields.io/badge/last%20updated-2026--12--13-informational)

![type: incident](https://img.shields.io/badge/type-incident-8b0000) ![severity: sev2](https://img.shields.io/badge/severity-sev2-orange)

![service: redis](https://img.shields.io/badge/service-redis-0e7490) ![service: web](https://img.shields.io/badge/service-web-0e7490)

![tag: redis](https://img.shields.io/badge/tag-redis-lightgrey) ![tag: memory](https://img.shields.io/badge/tag-memory-lightgrey) ![tag: sessions](https://img.shields.io/badge/tag-sessions-lightgrey)

<!-- synonyms: cache, maxmemory, eviction, users logged out, cart lost, login loop, session lost, redis full, out of memory -->

## Summary

Redis reaches `maxmemory`. New sessions fail, and users are logged out at checkout.

## Symptoms

- Alert: `RedisMemoryHigh`
- Error message: `OOM command not allowed when used memory > 'maxmemory'`
- User-visible effect: users lose their cart and must log in again.

## Impact

Users cannot start checkout. Revenue loss.

## Diagnosis

1. Check the memory use:
   ```bash
   redis-cli -h redis.example.com INFO memory | grep used_memory_human
   ```
   Expected result: a value near `maxmemory`.
2. Check the eviction policy:
   ```bash
   redis-cli -h redis.example.com CONFIG GET maxmemory-policy
   ```
   Expected result: `volatile-lru`. If it is `noeviction`, that is the cause.

## Resolution

1. Set the eviction policy:
   ```bash
   redis-cli -h redis.example.com CONFIG SET maxmemory-policy volatile-lru
   ```
   Expected result: `OK`.

> **Warning:** The next step logs out the users whose sessions have no expiry time. Do not delete all `sess:*` keys: that logs out every user.

2. Delete only the session keys that have no expiry time (TTL `-1`). These keys never expire, so they fill the memory:
   ```bash
   redis-cli -h redis.example.com --scan --pattern "sess:*" | while read -r key; do
     [ "$(redis-cli -h redis.example.com TTL "$key")" = "-1" ] && redis-cli -h redis.example.com UNLINK "$key"
   done
   ```
   Expected result: `(integer) 1` for each deleted key.

## Verification

- [ ] `used_memory` is below 75% of `maxmemory`.
- [ ] `RedisMemoryHigh` is resolved.

## Escalation

Escalate to the storefront-team lead after 30 minutes.

## Related INC/RITMs

- [INC0043302](https://servicecentral.example.com/ticket/INC0043302): Users logged out during checkout, 2026-11-30

## Related

- TODO: Link the Redis sizing ticket

## Changelog
- 2026-12-13: Fixed session cleanup command so it deletes only sessions with no expiry
- 2026-12-01: Added eviction policy check
- 2026-07-07: Created Redis OOM runbook
