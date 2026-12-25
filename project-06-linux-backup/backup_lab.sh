#!/usr/bin/env bash
set -euo pipefail
STAMP=$(date +%Y%m%d\_%H%M%S)
DEST="$HOME/backups/lab_backup_${STAMP}.tar.gz"
tar -czf "$DEST" -C "$HOME" it-support-portfolio
ls -lh "$DEST"
