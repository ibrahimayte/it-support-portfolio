# Projet 11 : Validation GPO/SMB sur Windows 11 & contrôle de santé lab (`ytecoly.com`)

## Objectif
Vérifier l'intégration complète de **Windows 11** (`192.168.0.128`) dans le domaine `ytecoly.com` (accès SMB et GPO) et automatiser un contrôle de disponibilité/ports (`53`, `445`) depuis `ubuntuserver`.

## Contenu
- `check_lab.sh` : vérifie le ping des hôtes (`192.168.0.1`, `192.168.0.10`, `192.168.0.128`), la résolution DNS et l'accessibilité des ports DNS/SMB.
