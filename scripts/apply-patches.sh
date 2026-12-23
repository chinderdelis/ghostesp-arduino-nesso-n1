#!/usr/bin/env bash
# Apply every patch in patches/ to GhostESP-src.
set -euo pipefail
cd "$(dirname "$0")/.."
git -C GhostESP-src -c user.name=build -c user.email=build@localhost am "$PWD"/patches/*.patch
