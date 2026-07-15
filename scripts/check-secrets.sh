#!/usr/bin/env bash

set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

blocked_files='(^|/)(\.env([^/]*)?|local\.properties)$|\.(pem|key|jks|keystore)$'
secret_patterns='github_pat_[A-Za-z0-9_]{20,}|gh[oprsu]_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9_-]{20,}|AIza[0-9A-Za-z_-]{20,}|AKIA[0-9A-Z]{16}|BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY'

bad_files="$(git ls-files | grep -E "$blocked_files" || true)"
if [[ -n "$bad_files" ]]; then
  echo "Blocked sensitive files are tracked:"
  echo "$bad_files"
  exit 1
fi

matches="$(git grep -nEI "$secret_patterns" -- . ':!scripts/check-secrets.sh' || true)"
if [[ -n "$matches" ]]; then
  echo "Possible credentials found in tracked files:"
  echo "$matches"
  exit 1
fi

echo "Secret scan passed."
