#!/usr/bin/env bash
set -euo pipefail

echo "=== 1. Check local repos ==="
for d in /home/jack/confusiontransposeD /home/jack/fiftyevaluation /home/jack/ascend-operator-rag /home/jack/cannsubmit-mcp /home/jack/ascend-apex; do
  if [ -d "$d" ]; then
    echo "OK: $d ($(git -C "$d" rev-parse --short HEAD 2>/dev/null || echo 'no-git'))"
  else
    echo "MISSING: $d"
  fi
done

echo "=== 2. Check apex CLI ==="
command -v apex || echo "apex not in PATH; install from tools/ascend-apex"

echo "=== 3. Check nb 910B4 pod & CANN 9.1.0 ==="
apex status --check-nb
