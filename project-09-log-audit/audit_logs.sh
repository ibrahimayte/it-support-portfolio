#!/usr/bin/env bash
set -euo pipefail

STAMP="$(date +%Y%m%d\_%H%M%S)"
OUT="$HOME/reports/lab_audit_${STAMP}.txt"

{
  echo "=== RAPPORT AUDIT LAB - $(date -Iseconds) ==="
  echo ""
  echo "--- Tentatives SSH echouees (24h) ---"
  journalctl -u ssh --since "24 hours ago" --no-pager 2>/dev/null | grep -iE "failed|invalid|authentication failure" || echo "Aucune tentative echouee detectee."
  echo ""
  echo "--- Connexions SSH reussies (24h) ---"
  journalctl -u ssh --since "24 hours ago" --no-pager 2>/dev/null | grep -i "Accepted" || echo "Aucune connexion recente."
  echo ""
  echo "--- Erreurs noyau / services (priorite err) ---"
  journalctl -p err --since "24 hours ago" --no-pager -n 20 || true
  echo ""
  echo "--- Espace disque ---"
  df -h /
} > "$OUT"

echo "Rapport genere : $OUT"
