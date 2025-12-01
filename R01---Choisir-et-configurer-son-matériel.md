# Choisir et configurer son matériel

Indice: R01
Niveau de durcissement: Renforcé
Person: Nath'

# Description

Il est conseillé d’appliquer les recommandations du support matériel mentionnées dans la note technique « Recommandations de configuration matérielle de postes clients et serveurs x86 ».

# Mise en place

Voici les recommandations générales sur le matériel à utiliser : 
1. Architecture CPU
- Utiliser des processeurs x86 récents avec un support concernant les extensions de sécurité suivantes :
- NX / XD (No-eXecute / eXecute Disable) pour protéger la mémoire.
- VT-x / AMD-V pour une virtualisation sécurisée (si nécessaire).
- SMEP / SMAP sur processeurs récents pour l’isolation noyau/utilisateur.

2. Mémoire et stockage
- Mémoire ECC (Error-Correcting Code) sur les serveurs critiques pour éviter la corruption silencieuse.
- Disques fiables avec support RAID ou redondance matérielle pour les serveurs.

3. Module de sécurité matériel (TPM/HSM)
- TPM 2.0 pour stocker les clés et sécuriser le boot.
- HSM si signatures ou opérations cryptographiques sensibles sont nécessaires.

4. Périphériques et interfaces
- Désactiver les interfaces inutiles ou non sécurisées (ex. ports série, USB non nécessaires).
- Assurer que les firmwares sont à jour pour corriger les vulnérabilités.

5. Réseau
- Cartes réseau compatibles avec la sécurité (support VLAN, isolation, SR-IOV si besoin de virtualisation).
- Possibilité de filtrer ou contrôler les accès dès le niveau matériel (si besoin).


Sur une machine virtuelle, il n’est pas possible de choisir son matériel dédié, il faut alors agir directement au niveau du serveur de virtualisation. Il nous est conseillé de choisir des matériaux sûrs avec leurs micro-codes à jour.

Dans notre cas (avec VirtualBox), nous ne sommes pas concerné par cette étape.

# Sources
- [Recommandations de configuration matérielle de postes clients et serveurs x86](https://cyber.gouv.fr/publications/recommandations-de-configuration-materielle-de-postes-clients-et-serveurs-x86)