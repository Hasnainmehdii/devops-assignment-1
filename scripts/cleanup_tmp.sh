#!/usr/bin/env bash
set -euo pipefail
BACKUP_DIR="/tmp/devops-backups"
mkdir -p "$BACKUP_DIR"
echo "Current backups in $BACKUP_DIR:"
ls -1t "$BACKUP_DIR" 2>/dev/null || true
# Remove older backups and keep only the latest archive
ls -1t "$BACKUP_DIR"/*.tar.gz 2>/dev/null | tail -n +2 | xargs -r rm -f
echo "Remaining backups after cleanup:"
ls -lh "$BACKUP_DIR"
