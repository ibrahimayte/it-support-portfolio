# Projet 13 : Hygiène DNS/DHCP & audit d'intégrité du portfolio GitHub

## Objectif
Vérifier la cohérence documentaire de `ibrahimayte/it-support-portfolio` (branche `main`) et rappeler les contrôles graphiques DNS/DHCP après l'ajout de la double carte réseau (`Bridged` / `NAT`) sur `WIN-FTPF19R6EPR.ytecoly.com`.

## Script
- `audit_portfolio.sh` : contrôle l'état Git, les 5 derniers commits, la liste des projets et la présence de chaque `README.md`.

Exécuter le script dans un environnement Bash avec Git installé. Il accepte un chemin de dépôt en premier argument ; sans argument, il utilise `~/it-support-portfolio`.
