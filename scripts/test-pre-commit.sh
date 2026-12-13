#!/bin/sh
# Self-check for .githooks/pre-commit. Run: sh scripts/test-pre-commit.sh
hook="$(cd "$(dirname "$0")/.." && pwd)/.githooks/pre-commit"
repo=$(mktemp -d); cd "$repo" && git init -q; fail=0
check() { # $1=ok|bad  $2=path  $3=size in bytes
  git rm -q --cached -r . >/dev/null 2>&1; rm -rf projects images  # fresh files: macOS names ignore case
  mkdir -p "$(dirname "$2")"; head -c "$3" /dev/zero > "$2"; git add "$2"
  sh "$hook" 2>/dev/null; r=$?
  if [ "$1" = ok ] && [ $r -ne 0 ] || [ "$1" = bad ] && [ $r -eq 0 ]; then echo "FAIL ($1): $2"; fail=1; fi; }
a=projects/pay-api/incidents/assets/db-pool
check ok  "$a/01-grafana-pool-usage.png" 100
check ok  "projects/pay-api/setup/assets/local-dev/12-arch.svg" 100
check ok  "projects/pay-api/README.md" 600000
check bad "$a/1-grafana.png" 100
check bad "$a/01-Grafana.png" 100
check bad "$a/01-grafana.PNG" 100
check bad "$a/01-grafana.webp" 100
check bad "projects/pay-api/incidents/01-grafana.png" 100
check bad "images/01-grafana.png" 100
check bad "$a/01-big.png" 600000
cd / && rm -rf "$repo"; [ $fail -eq 0 ] && echo "all passed"; exit $fail
