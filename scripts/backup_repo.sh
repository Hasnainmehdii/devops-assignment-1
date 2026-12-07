#!/usr/bin/env bash
set -euo pipefail
BACKUP_DIR="/tmp/devops-backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_NAME="devops-assignment-1_${TIMESTAMP}.tar.gz"
tar -czf "${BACKUP_DIR}/${ARCHIVE_NAME}" --exclude=".git" .
echo "Backup created: ${BACKUP_DIR}/${ARCHIVE_NAME}"
ls -lh "$BACKUP_DIR"
