# Projet 5 : Supervision, Réseau & Durcissement Linux (ubuntuserver)

## Architecture
- `ens33` (NAT Lab, IP statique Netplan) : `192.168.0.100/24`
- `ens36` (Bridge Internet/SSH, DHCP) : `192.168.1.209/24`

## Réalisations
1. Correction du routage (passerelle par défaut unique via `192.168.1.1` sur `ens36`).
2. Persistance de l'adresse IP statique `192.168.0.100/24` sur `ens33` via `/etc/netplan/99-lab-ens33.yaml`.
3. Installation et activation de `openssh-server` (port 22).
4. Création du script de contrôle `lab_check.sh` (interfaces, ping `192.168.0.1` / `192.168.0.10`, `uptime`, `df -h /`).
5. Durcissement de base : `PermitRootLogin no` et pare-feu `ufw` (port 22 + sous-réseau `192.168.0.0/24`).
