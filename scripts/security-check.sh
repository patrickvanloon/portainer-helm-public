#!/usr/bin/env bash
set -euo pipefail
if grep -RInE --exclude='security-check.sh' --exclude='README.md' --exclude-dir='.git' '(-----BEGIN (RSA |OPENSSH |EC |DSA )?PRIVATE KEY-----|ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|password:[[:space:]]*[^#[:space:]]+|token:[[:space:]]*[^#[:space:]]+|api[_-]?key:[[:space:]]*[^#[:space:]]+|192\.168\.|home\.idextro\.com)' charts; then
  echo 'Potential secret or private infrastructure value found. Publication blocked.' >&2
  exit 1
fi
if grep -RIn 'idextro.com' charts; then echo 'Private domain in chart. Publication blocked.' >&2; exit 1; fi
echo 'Basic static scan passed. Manual review is still required.'
