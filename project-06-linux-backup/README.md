# Projet 6 : Sauvegarde automatisée & rétention (`tar` + `cron`)

- **Script :** `backup_lab.sh` crée une archive compressée horodatée dans `~/backups/`.
- **Archive validée :** `lab_backup_20261225_001249.tar.gz`.
- **Planification prévue :** exécution quotidienne à 02h00 via `crontab`.
- **Rétention prévue :** suppression automatique des archives `lab_backup_*.tar.gz` de plus de 7 jours.

> La tâche cron n'a pas pu être installée depuis cet environnement Windows : `crontab` et une distribution Linux WSL ne sont pas disponibles. La planification et la rétention restent à configurer sur l'hôte Linux du lab.
