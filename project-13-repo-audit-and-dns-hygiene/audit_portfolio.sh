#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="${1:-$HOME/it-support-portfolio}"

echo "=== AUDIT PORTFOLIO GIT - $(date -Iseconds) ==="
git -C "$REPO_DIR" status -s
echo "--- Branche & dernier commit ---"
git -C "$REPO_DIR" rev-parse --abbrev-ref HEAD
git -C "$REPO_DIR" log -n 5 --oneline

echo "--- Projets présents ---"
find "$REPO_DIR" -maxdepth 1 -mindepth 1 -type d ! -name '.git' | sort

echo "--- Vérification présence README.md ---"
for dir in "$REPO_DIR"/project-*; do
  [ -d "$dir" ] || continue
  if [ -f "$dir/README.md" ]; then
    echo "[OK] $(basename "$dir")/README.md"
  else
    echo "[WARN] $(basename "$dir")/README.md manquant"
  fi
done
