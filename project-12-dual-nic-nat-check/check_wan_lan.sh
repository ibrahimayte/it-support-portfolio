#!/usr/bin/env bash
set -euo pipefail

DC_IP="192.168.0.1"
DOMAIN="ytecoly.com"
WAN_IP="1.1.1.1"
WAN_HOST="example.org"

echo "=== CHECK WAN/LAN LAB - $(date -Iseconds) ==="

echo "--- Interfaces & routes ---"
ip -br a
ip route

echo "--- LAN / AD ---"
if ping -c 1 -W 2 "$DC_IP" >/dev/null 2>&1; then
  echo "[OK] DC $DC_IP joignable"
else
  echo "[WARN] DC $DC_IP injoignable"
fi

if command -v dig >/dev/null 2>&1; then
  echo "[INFO] DNS interne: $(dig @"$DC_IP" "$DOMAIN" +short | tr '\n' ' ')"
else
  getent hosts "$DOMAIN" || true
fi

echo "--- WAN / Internet ---"
if ping -c 1 -W 2 "$WAN_IP" >/dev/null 2>&1; then
  echo "[OK] Routage sortant vers $WAN_IP"
else
  echo "[WARN] Pas de réponse ICMP vers $WAN_IP"
fi

if command -v dig >/dev/null 2>&1; then
  echo "[INFO] DNS externe: $(dig +short "$WAN_HOST" | head -n 1 || true)"
fi

if command -v curl >/dev/null 2>&1; then
  code="$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 "https://$WAN_HOST" || true)"
  echo "[INFO] HTTPS $WAN_HOST -> HTTP $code"
fi
