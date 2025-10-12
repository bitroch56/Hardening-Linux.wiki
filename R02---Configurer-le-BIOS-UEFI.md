# Configurer le BIOS/UEFI

Indice: R02
Niveau de durcissement: Intermédiaire
Person: Nath'

# Description

Il est conseillé d’appliquer les recommandations de la configuration du BIOS/UEFI mentionnées dans la note technique « Recommandations de configuration matérielle de postes clients et serveurs x86 ».

# Mise en place

Voici les recommandations générales : 
1. Secure Boot
- Activer pour vérifier que le système démarre uniquement avec des logiciels et noyaux signés.

2. TPM (Trusted Platform Module)
- Activer TPM 2.0 pour sécuriser le stockage de clés cryptographiques et permettre le chiffrement de disque (BitLocker ou LUKS).

3. Protection de la mémoire
- Activer NX/XD (No-eXecute / eXecute Disable).
- Sur processeurs récents : SMEP / SMAP si disponible.

4. Virtualisation
- Activer VT-x / AMD-V si la virtualisation est nécessaire.
- Activer Intel VT-d / AMD-Vi pour l’isolation des périphériques (IOMMU).

5. Contrôle des périphériques
- Désactiver les ports ou interfaces non nécessaires (USB, ports série, FireWire).
- Limiter le démarrage sur périphériques externes (USB/CD) si non utilisé.

6. Mot de passe BIOS/UEFI
- Configurer un mot de passe pour l’accès au BIOS/UEFI afin d’empêcher les modifications non autorisées.

7. Mises à jour firmware
- Maintenir le BIOS/UEFI à jour pour corriger les vulnérabilités de sécurité.

Étant en environnement virtualisé, nous ne sommes pas concerné par cette étape. En revanche, sur un vrai poste, il aurait fallu désactiver les périphériques inutiles (USB, carte son…), protéger le BIOS par mot de passe, etc.