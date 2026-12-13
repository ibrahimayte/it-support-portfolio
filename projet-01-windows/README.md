# Projet 1 — Préparation, Sécurisation & Diagnostic du Poste Client Windows

- **Machine :** DESKTOP-SJRAO6A (Windows 10 Pro, Build 17763)[cite: 22, 24]
- **IP Statique :** 192.168.1.2 (Domaine : ytecoly.com)[cite: 22]
- **Comptes & Sécurité :** Compte utilisateur standard local créé et testé avec contrôle UAC.
- **Services vérifiés :** Dnscache (Running), LanmanWorkstation (Running), TrustedInstaller (Running), wuauserv (Stopped), vss (Stopped / Manual)[cite: 24, 28].
- **Diagnostic d'intégrité :** DISM /CheckHealth et /ScanHealth OK (S_OK) ; sfc /scannow bloqué par l'absence de wrpint.dll (0x8007007e) dans le servicing stack (CBS.log)[cite: 24, 25].
- **Journal & Restauration :** Événements système vérifiés (DistributedCOM ID 10016, Winlogon ID 7001) ; point de restauration indisponible via le fournisseur WMI SystemRestore sur cette VM[cite: 27, 28].
