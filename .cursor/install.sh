#!/usr/bin/env bash
set -euo pipefail

# Idempotent bootstrap for Cloud Agent environments.
#
# The repository currently ships no dependency manifests, so every branch below
# is guarded and this script is a safe no-op today. As soon as application code
# adds a recognized manifest, the matching ecosystem is bootstrapped
# automatically without any further environment changes.

echo "install: bootstrapping The Sanctuary Initiative"

if [ -f package-lock.json ]; then
  npm ci
elif [ -f package.json ]; then
  npm install
fi

if [ -f pnpm-lock.yaml ]; then
  corepack enable && corepack pnpm install --frozen-lockfile
fi

if [ -f yarn.lock ]; then
  corepack enable && corepack yarn install --immutable
fi

if [ -f go.mod ]; then
  go mod download
fi

if [ -f Cargo.toml ]; then
  cargo fetch
fi

echo "install: bootstrap complete"
