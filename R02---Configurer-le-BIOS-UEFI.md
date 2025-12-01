# Configurer le BIOS/UEFI

Indice: R02
Niveau de durcissement: Intermédiaire
Person: Nath'

# Description

Il est conseillé d’appliquer les recommandations de la configuration du BIOS/UEFI mentionnées dans la note technique « Recommandations de configuration matérielle de postes clients et serveurs x86 ».

# Mise en place
Il existe plusieurs recommandations générales concernant la configuration du BIOS. Cette étape est critique car elle permet de sécuriser le démarrage de la machine. Voici une liste des recommandations : 

1. Secure Boot
- Activer pour vérifier que le système démarre uniquement avec des logiciels et noyaux signés.

2. TPM (Trusted Platform Module)
- Activer TPM 2.0 pour sécuriser le stockage de clés cryptographiques et permettre le chiffrement de disque (BitLocker ou LUKS).

3. Protection de la mémoire
- Activer NX/XD (No-eXecute / eXecute Disable) pour empêcher l’exécution de code dans des zones mémoire non prévues à cet effet.
- Sur des processeurs récents (si disponible) : 
  - SMEP pour empêcher le noyau d’exécuter du code situé en espace utilisateur
  - SMAP qui empêche le noyau de lire ou écrire depuis la mémoire utilisateur.

4. Virtualisation
- Activer VT-x / AMD-V si la virtualisation est nécessaire.
- Activer Intel VT-d / AMD-Vi pour l’isolation des périphériques (IOMMU).

5. Contrôle des périphériques
- Désactiver les ports ou interfaces non nécessaires (USB, ports série, FireWire).
- Limiter le démarrage sur périphériques externes (USB/CD) si non utilisé.

6. Mot de passe BIOS/UEFI
- Configurer un mot de passe pour l’accès au BIOS/UEFI afin d’empêcher des modifications non autorisées.

7. Mises à jour firmware
- Maintenir le BIOS/UEFI à jour pour corriger les vulnérabilités de sécurité.

Étant en environnement virtualisé, nous ne sommes pas concerné par cette étape. En revanche, sur un vrai poste, il aurait fallu désactiver les périphériques inutiles (USB, carte son…), protéger le BIOS par mot de passe, etc.

# Sources
- [Recommandations de configuration matérielle de postes clients et serveurs x86](https://cyber.gouv.fr/publications/recommandations-de-configuration-materielle-de-postes-clients-et-serveurs-x86)