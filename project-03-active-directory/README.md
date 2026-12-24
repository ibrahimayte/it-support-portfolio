# Projet 3 : Administration Active Directory & Partage SMB

## Architecture du Lab (192.168.0.0/24)
- **Contrôleur de domaine (WIN SERVER)** : 192.168.0.1 (ytecoly.com)
- **Client Windows 10 (DESKTOP-SJRAO6A)** : 192.168.0.10
- **Serveur Ubuntu (ubuntuserver)** : 192.168.0.100 (ens33)

## Réalisations
1. Reconstruction de la structure AD : OU ``ENTREPRISE-YTECOLY`` (sous-OUs ``Utilisateurs``, ``Ordinateurs``, ``Groupes``).
2. Création du groupe de sécurité ``Sec-Employes`` et de l'utilisateur ``safi.sonko``.
3. Création du partage SMB ``\\192.168.0.1\Commun-Employes``.
4. Résolution d'une rupture de relation de confiance (``Test-ComputerSecureChannel`` = False) suite à la reconstruction du DC : sortie vers ``WORKGROUP`` puis ré-association propre au domaine ``ytecoly.com``.
