# Projet 7 : Authentification SSH par clé (Windows → Ubuntu)

## Objectif
Configurer une connexion SSH sans mot de passe entre le poste Windows d'administration et le serveur Ubuntu (`ubuntuserver`, `192.168.1.209` / `192.168.0.100`).

## Étapes réalisées
1. Génération d'une paire de clés `ed25519` sur Windows :
   ```powershell
   ssh-keygen -t ed25519 -C "ytecoly-lab" -f "$env:USERPROFILE\.ssh\id_ed25519"
   ```
2. Déploiement de la clé publique dans `~/.ssh/authorized_keys` sur `ubuntuserver` avec les permissions strictes (`700` sur `~/.ssh`, `600` sur `authorized_keys`).
3. Validation de la connexion directe sans mot de passe :
   ```powershell
   ssh -i "$env:USERPROFILE\.ssh\id_ed25519" ytecoly@192.168.1.209 "hostname && ip -br a show ens33"
   ```
