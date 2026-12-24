# Projet 5 : Supervision, Réseau & Durcissement Linux (ubuntuserver)

## Architecture
- `ens33` (NAT Lab) : `192.168.0.100/24`
- `ens36` (Bridge Internet/SSH) : `192.168.1.209/24`

## Réalisations
1. Correction du routage (suppression de la passerelle par défaut conflictuelle sur `ens33`).
2. Installation et activation de `openssh-server` (port 22).
3. Création du script de contrôle `lab_check.sh` (interfaces, ping `192.168.0.1` / `192.168.0.10`, `uptime`, `df -h /`).
4. Durcissement de base : `PermitRootLogin no` et pare-feu `ufw` (port 22 + sous-réseau `192.168.0.0/24`).
