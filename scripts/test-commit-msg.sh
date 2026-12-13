#!/bin/sh
# Self-check for .githooks/commit-msg. Run: sh scripts/test-commit-msg.sh
hook="$(dirname "$0")/../.githooks/commit-msg"; tmp=$(mktemp); fail=0
check() { printf '%s\n' "$2" > "$tmp"; sh "$hook" "$tmp" 2>/dev/null; r=$?
  if [ "$1" = ok ] && [ $r -ne 0 ] || [ "$1" = bad ] && [ $r -eq 0 ]; then echo "FAIL ($1): $2"; fail=1; fi; }
check ok  "docs(payments-api): add incident runbook for db pool"
check ok  "feat(templates)!: rename symptoms section"
check ok  "chore: add hook"
check ok  "$(printf 'docs(api): add runbook\r')"
check ok  "Merge branch 'main'"
check bad "added a runbook"
check bad "docs(Payments): add runbook"
check bad "docs(api): add runbook."
check bad "docs(api):add runbook"
check bad "docs(api): $(printf 'x%.0s' $(seq 1 70))"
rm -f "$tmp"; [ $fail -eq 0 ] && echo "all passed"; exit $fail
