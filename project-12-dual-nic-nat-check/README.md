# Projet 12 : Double carte réseau (Bridged / NAT), sortie Internet & contrôle WAN/LAN

## Objectif
Documenter la coexistence de l'accès Internet (carte Bridged `192.168.1.0/24` / routage NAT) et du réseau local du domaine `ytecoly.com` (`192.168.0.0/24`), puis automatiser un contrôle de santé WAN/LAN depuis `ubuntuserver`.

## Script
- `check_wan_lan.sh` : affiche les interfaces/routes, vérifie l'accès au DC `192.168.0.1`, la résolution DNS interne (`ytecoly.com`) et la connectivité sortante (`1.1.1.1` / HTTPS).

Exécuter le script depuis `ubuntuserver`; les tests de connectivité reflètent le routage et le DNS configurés sur cette machine.
