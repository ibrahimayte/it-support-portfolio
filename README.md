@"
# Projet 3 — Active Directory & Gestion des Accès (ytecoly.com)

- **Contrôleur de domaine :** WINSERV.ytecoly.com
- **Arborescence OU :** ENTREPRISE-YTECOLY avec les sous-OU Utilisateurs, Ordinateurs et Groupes
- **Groupe de sécurité :** Sec-Employes créé dans OU=Groupes,OU=ENTREPRISE-YTECOLY,DC=ytecoly,DC=com
- **Compte utilisateur :** Safi Sonko (safi.sonko / safi.sonko@ytecoly.com) créé, activé et ajouté à Sec-Employes
"@ | Set-Content -Path .\projet-03-active-directory\README.md -Encoding UTF8; git add .\projet-03-active-directory\README.md; git commit -m "Complete Project 3 Active Directory OUs, Sec-Employes group and safi.sonko user"; git push

