# TLS certificate expired on the public API

![Owner: platform-team](https://img.shields.io/badge/owner-platform--team-57606a)
![Last Updated: 2025-09-14](https://img.shields.io/badge/last%20updated-2025--09--14-informational)

![type: incident](https://img.shields.io/badge/type-incident-8b0000) ![severity: sev1](https://img.shields.io/badge/severity-sev1-red)

![service: api](https://img.shields.io/badge/service-api-0e7490)

![tag: tls](https://img.shields.io/badge/tag-tls-lightgrey) ![tag: certificate](https://img.shields.io/badge/tag-certificate-lightgrey) ![tag: cert-manager](https://img.shields.io/badge/tag-cert--manager-lightgrey)

<!-- synonyms: ssl, cert, https down, x509, letsencrypt, certificate renewal, not private warning, site down, outage, acme -->

## Summary

The TLS certificate for `api.example.com` expired because cert-manager could not renew it. All clients fail to connect.

## Symptoms

- Alert: `CertificateExpiringSoon` (7 days before), then `BlackboxProbeFailed`
- Error message: `x509: certificate has expired or is not yet valid`
- User-visible effect: browsers show "Your connection is not private".

## Impact

All API clients fail. This is a full outage.

## Diagnosis

1. Check the certificate end date:
   ```bash
   echo | openssl s_client -connect api.example.com:443 2>/dev/null | openssl x509 -noout -enddate
   ```
   Expected result: a date in the past.
2. Check the cert-manager Certificate status:
   ```bash
   kubectl -n api describe certificate api-tls
   ```
   Expected result: `Ready: False` and a renewal error.

## Resolution

> **Warning:** Do not delete the secret before the new certificate is ready. Ingress then serves no certificate.

1. Start a manual renewal:
   ```bash
   cmctl renew api-tls -n api
   ```
   Expected result: `Manually triggered issuance of Certificate api/api-tls`.
2. Wait until the certificate is ready:
   ```bash
   kubectl -n api wait certificate/api-tls --for=condition=Ready --timeout=5m
   ```
   Expected result: `certificate.cert-manager.io/api-tls condition met`.
3. If the renewal fails with a DNS-01 error, check the DNS provider API token in the secret store entry `platform/dns-api-token`.

## Verification

- [ ] `openssl` shows an end date about 90 days in the future.
- [ ] `BlackboxProbeFailed` is resolved.

## Escalation

This is sev1. Page the platform-team lead at once. Tell #incidents every 30 minutes.

## Related INC/RITMs

- [RITM0011920](https://servicecentral.example.com/ticket/RITM0011920): Request new DNS API token for cert-manager, 2025-09-14
- [INC0029114](https://servicecentral.example.com/ticket/INC0029114): api.example.com certificate expired, 2025-09-13

## Related

- Postmortem: TODO

## Changelog
- 2025-09-14: Created TLS certificate runbook
