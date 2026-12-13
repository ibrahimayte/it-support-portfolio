# Projet 1 ? Pr?paration, S?curisation & Diagnostic du Poste Client Windows

- **Machine :** DESKTOP-SJRAO6A (Windows 10 Pro, Build 17763)[cite: 22, 24]
- **IP Statique :** 192.168.1.2 (Domaine : ytecoly.com)[cite: 22]
- **Comptes & S?curit? :** Compte utilisateur standard local cr?? et test? avec contr?le UAC.
- **Services v?rifi?s :** Dnscache (Running), LanmanWorkstation (Running), TrustedInstaller (Running), wuauserv (Stopped), vss (Stopped / Manual)[cite: 24, 28].
- **Diagnostic d'int?grit? :** DISM /CheckHealth et /ScanHealth OK (S_OK) ; sfc /scannow bloqu? par l'absence de wrpint.dll (0x8007007e) dans le servicing stack (CBS.log)[cite: 24, 25].
- **Journal & Restauration :** ?v?nements syst?me v?rifi?s (DistributedCOM ID 10016, Winlogon ID 7001) ; point de restauration indisponible via le fournisseur WMI SystemRestore sur cette VM[cite: 27, 28].
