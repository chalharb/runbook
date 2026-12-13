# API pods restart with OOMKilled

![Owner: platform-team](https://img.shields.io/badge/owner-platform--team-57606a)
![Last Updated: 2026-11-02](https://img.shields.io/badge/last%20updated-2026--11--02-informational)

![type: incident](https://img.shields.io/badge/type-incident-8b0000) ![severity: sev2](https://img.shields.io/badge/severity-sev2-orange)

![service: api](https://img.shields.io/badge/service-api-0e7490)

![tag: kubernetes](https://img.shields.io/badge/tag-kubernetes-lightgrey) ![tag: memory](https://img.shields.io/badge/tag-memory-lightgrey) ![tag: crashloop](https://img.shields.io/badge/tag-crashloop-lightgrey)

<!-- synonyms: out of memory, oom, memory leak, k8s, pod restarts, crashloopbackoff, container killed, 502 errors, heap, node.js memory -->

## Summary

API pods use more memory than their limit. Kubernetes stops them with `OOMKilled` and restarts them. Requests fail during each restart.

## Symptoms

- Alert: `KubePodCrashLooping`
- Error message: `Last State: Terminated, Reason: OOMKilled`
- User-visible effect: some requests fail with HTTP 502.

## Impact

About 10% of API requests fail while pods restart.

## Diagnosis

1. Find the pods that restart:
   ```bash
   kubectl -n api get pods --sort-by=.status.containerStatuses[0].restartCount
   ```
   Expected result: pods with a high RESTARTS count.
2. Check the reason for the last restart:
   ```bash
   kubectl -n api describe pod <pod-name> | grep -A3 "Last State"
   ```
   Expected result: `Reason: OOMKilled`.
3. Check the memory use in the Grafana dashboard "API / Pods". Look for a memory line that grows and does not go down.

## Resolution

1. Raise the memory limit for a short time:
   ```bash
   kubectl -n api set resources deployment/api --limits=memory=1536Mi
   ```
   Expected result: `deployment.apps/api resource requirements updated`.
2. Take a heap snapshot from one pod before it restarts, and attach it to the incident ticket:
   ```bash
   kubectl -n api exec <pod-name> -- node -e "require('v8').writeHeapSnapshot('/tmp/heap.heapsnapshot')"
   ```
3. If a deployment started the problem, roll it back. Use [Roll back the API Helm release](../rollbacks/rollback-api-helm-release.md).
4. TODO: Which team owns the memory leak fix?

## Verification

- [ ] No pod restarts for 15 minutes.
- [ ] Memory use is below 80% of the limit.

## Escalation

Escalate to the platform-team lead if pods still restart 30 minutes after the limit change.

## Related INC/RITMs

- [INC0041877](https://servicecentral.example.com/ticket/INC0041877): API 502 errors, pods OOMKilled, 2026-11-01
- [INC0038810](https://servicecentral.example.com/ticket/INC0038810): API restarts after v2.9.0 release, 2026-06-19

## Related

- [Roll back the API Helm release](../rollbacks/rollback-api-helm-release.md)

## Changelog
- 2026-11-02: Added heap snapshot step
- 2026-06-20: Created OOMKilled runbook
