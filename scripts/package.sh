#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mkdir -p "$ROOT/dist"
rm -f "$ROOT/dist/deployment.zip"
cd "$ROOT"
zip -j dist/deployment.zip templates/ec2.yaml
