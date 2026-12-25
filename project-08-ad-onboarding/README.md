# Projet 8 : Onboarding automatique Active Directory (PowerShell + CSV)

## Objectif
Automatiser la création de comptes utilisateurs dans l'OU `Utilisateurs` (`ENTREPRISE-YTECOLY`, `ytecoly.com`) et leur ajout au groupe de sécurité `Sec-Employes` à partir d'un fichier CSV.

## Fichiers
- `nouveaux_employes.csv` : liste des nouveaux arrivants (`moussa.diallo`, `amina.ndiaye`).
- `onboarding.ps1` : script PowerShell idempotent qui crée les comptes manquants et ajoute les utilisateurs au groupe `Sec-Employes` s'ils n'en sont pas déjà membres.

Les mots de passe initiaux sont demandés de manière sécurisée à l'exécution et ne sont pas stockés dans le CSV. Chaque nouvel utilisateur doit changer son mot de passe à la première connexion.

## Vérification (WIN SERVER)
Après avoir placé les fichiers dans `C:\Lab-AD-Onboarding`, exécuter le script dans une session PowerShell disposant du module Active Directory :

```powershell
.\onboarding.ps1
Get-ADGroupMember -Identity "Sec-Employes" | Select-Object Name, SamAccountName
```
