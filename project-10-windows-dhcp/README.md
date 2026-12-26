# Projet 10 : Serveur DHCP Windows Server 2022, réservation IP et intégration Windows 11 (`ytecoly.com`)

## Objectif
Déployer et autoriser le rôle **DHCP** via l'interface graphique sur le contrôleur de domaine **Windows Server 2022** (`WIN-FTPF19R6EPR.ytecoly.com`)[cite: 8, 12], maintenir l'adressage fixe de **WIN 10 New** par réservation DHCP[cite: 13, 14], et intégrer une nouvelle machine cliente **Windows 11** au domaine `ytecoly.com`[cite: 1, 13].

## Résolution du prérequis réseau
- Identification et correction d'un conflit d'adresse IP (`Duplicate` sur `192.168.0.1` avec autoconfiguration APIPA `169.254.252.81` causé par une collision avec VMware `VMnet` / passerelle)[cite: 1, 3, 5, 6].
- Stabilisation de `WIN-FTPF19R6EPR` sur `192.168.0.1` (DNS `ytecoly.com`, pare-feu Domaine inactif sur la carte de lab)[cite: 8, 12].

## Configuration DHCP (`Lab-YTECOLY`)
- **Rôle & autorisation AD** : installation graphique du rôle DHCP, autorisation dans `ytecoly.com` sous `YTECOLY\Administrateur` et redémarrage du service[cite: 9, 10, 11].
- **Étendue IPv4** : `192.168.0.0/24` (`Lab-YTECOLY`), suffixe DNS `ytecoly.com`, serveur DNS `192.168.0.1`, passerelle `192.168.0.1`[cite: 12, 13, 14].
- **Réservation fixe (`WIN 10 New`)** : `192.168.0.10` liée à l'adresse MAC `00-0C-29-83-36-EF`, bail actif confirmé (`000c29833...` dans la console DHCP)[cite: 13, 14].
- **Client dynamique (`Windows 11`)** : intégration au domaine `ytecoly.com` et attribution du bail DHCP `192.168.0.128` (`DESKTOP-KFD8F4U...`, MAC `000c29f54d...`)[cite: 13].

## Vérifications effectuées
1. Contrôle de la console DHCP (`Baux d'adresses` et `Réservations`) sur `win-ftpf19r6epr.ytecoly.com`[cite: 13].
2. Contrôle des détails de `Ethernet0` sur `WIN 10 New` (`DHCP activé : Oui`, `192.168.0.10`, suffixe `ytecoly.com`)[cite: 14].
3. Vérification de l'appartenance au domaine `ytecoly.com` sur `Windows 11`.
