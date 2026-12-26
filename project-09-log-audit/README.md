# Projet 9 : Audit de logs & rapport système (`ubuntuserver`)

## Objectif
Centraliser dans un rapport horodaté (`~/reports/lab_audit_*.txt`) les tentatives SSH échouées/réussies, les erreurs `journalctl` de priorité `err` et l'occupation disque sur `ubuntuserver`.

## Script
- `audit_logs.sh` : extrait les journaux avec `journalctl` et l'occupation disque avec `df -h /`.

Exécuter sur `ubuntuserver`. Le compte doit avoir accès au journal système (par exemple via `sudo` ou le groupe `systemd-journal`) ; le rapport est écrit dans `~/reports/`.
