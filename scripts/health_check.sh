#!/usr/bin/env bash
set -euo pipefail
echo "=== System & Repo Health Check ==="
echo "User: $(whoami)"
echo "Date: $(date)"
echo "Current Directory: $(pwd)"
echo "Git Branch: $(git rev-parse --abbrev-ref HEAD)"
echo "Latest Commit: $(git log -1 --oneline)"
