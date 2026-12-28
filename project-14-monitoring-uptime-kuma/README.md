# Projet 14 : Supervision & alerting continu (Uptime Kuma)

## Objectif
Mettre en place une surveillance centralisée des services critiques du lab `ytecoly.com` depuis `ubuntuserver` (`192.168.0.100`).

## Déploiement
- Service : Uptime Kuma (`louislam/uptime-kuma:1`) en Docker sur le port `3001`, accès restreint à `192.168.0.0/24` via UFW.
- Persistance : volume Docker `uptime-kuma-data`.

## Sondes validées (6/6 en ligne)
- `ubuntuserver - SSH` (`192.168.0.100:22`)
- `WIN-SERVEUR - PING` (`192.168.0.1`)
- `WIN-SERVEUR - DNS` (`192.168.0.1:53`)
- `WIN-SERVEUR - SMB` (`192.168.0.1:445`)
- `WIN 10 New - PING` (`192.168.0.10`)
- `Windows 11 - PING` (`192.168.0.128`)

## Observation réelle
Détection puis rétablissement d'une perte de paquets sur `WIN 10 New` (`192.168.0.10`) et d'un timeout DNS transitoire sur `WIN-SERVEUR`.
