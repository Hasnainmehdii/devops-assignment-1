#!/usr/bin/env bash
set -euo pipefail
echo "=== 1. Running health_check.sh ==="
./scripts/health_check.sh
echo ""
echo "=== 2. Running backup_repo.sh ==="
./scripts/backup_repo.sh
echo ""
echo "=== 3. Running cleanup_tmp.sh ==="
./scripts/cleanup_tmp.sh
echo ""
echo "All Part 4 automation scripts completed successfully."
