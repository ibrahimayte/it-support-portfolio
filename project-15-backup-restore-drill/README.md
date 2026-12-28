# Projet 15 : Sauvegarde hors-site & test de restauration réel (Règle 3-2-1)

## Objectif
Valider une procédure de sauvegarde avec contrôle d'intégrité SHA256, simulation de restauration isolée et mesure du RTO.

## Résultats observés
- Archive : `lab_backup_20261228_091117.tar.gz` (intégrité `Réussi` avec `sha256sum -c`).
- Test de restauration dans `~/restore-test/it-support-portfolio` : RTO mesuré à `0 seconde(s)`.
