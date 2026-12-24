# Projet 4 : Stratégies de groupe (GPO) - ytecoly.com

- GPO créée et liée à l'OU `ENTREPRISE-YTECOLY` : `GPO-Commun-Employes`
- Mappage lecteur réseau `Z:` → `\\192.168.0.1\Commun-Employes`
- Validation client (`DESKTOP-M68B80P`) : `gpupdate /force`, `Get-PSDrive`, `gpresult /r`
