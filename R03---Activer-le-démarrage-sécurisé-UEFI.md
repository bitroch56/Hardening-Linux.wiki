# Objectif

Il est recommandé d’activer la configuration du démarrage sécurisé UEFI associée à la distribution.

# Classification

Niveau de durcissement ANSSI : Intermédiaire
Principe : Démarrage sécurisé UEFI

# Sources

* ANSSI, _Recommandations de configuration d'un système GNU/Linux_, rubrique _Démarrage sécurisé UEFI_
* [https://wiki.debian.org/SecureBoot](https://wiki.debian.org/SecureBoot)
* [https://www.kernel.org/doc/html/latest/admin-guide/efi-stub.html](https://www.kernel.org/doc/html/latest/admin-guide/efi-stub.html)

# Procédure

## Vérification préliminaire

1. Vérifier que le système utilise l’UEFI :

```bash
[ -d /sys/firmware/efi ] && echo "UEFI détecté" || echo "Legacy BIOS"
```

2. Vérifier que Secure Boot est supporté

Aucune action nécessaire : Debian 12 fournit nativement shim et GRUB signés.

## Installation des composants signés Debian

Installer les binaires EFI signés nécessaires au démarrage sécurisé :

```bash
sudo apt update
sudo apt install shim-signed shim grub-efi-amd64-signed grub2-common
```

Composants installés :

* `shimx64.efi` : signé Microsoft (permet le chargement en Secure Boot)
* `grubx64.efi` : signé Debian
* noyaux Debian : déjà signés

## Vérifications des binaires signés

1. Vérifier shim :

```bash
dpkg -l | grep shim
```

2. Vérifier GRUB signé :

```bash
dpkg -l | grep grub-efi-amd64-signed
```

3. Vérifier la signature du noyau :

```bash
sudo apt install sbsigntool
sbverify --list /boot/vmlinuz-$(uname -r)
```

## Activation de Secure Boot dans l’UEFI

1. Redémarrer la machine

2. Entrer dans le menu UEFI (F2, F10, F12, Del ou Esc selon constructeur)

3. Activer les options suivantes :
   * UEFI Boot = Enabled
   * Secure Boot = Enabled

4. Charger les clés standard (PK / KEK / db / dbx)

5. Sauvegarder puis redémarrer

## Vérification après redémarrage

1. Vérifier l’état de Secure Boot :

```bash
mokutil --sb-state
```

Attendu :

```
SecureBoot enabled
```

2. Vérifier les certificats UEFI actifs :

```bash
mokutil --list-enrolled
```

Certificats attendus :

* Microsoft Windows Production PCA
* Microsoft Corporation UEFI CA 2011 (KEK)
* Certificat Debian intégré dans shim

## Vérification de la chaîne de démarrage

1. Vérifier que shim est utilisé :

```bash
efibootmgr -v
```

Entrée attendue :

```
/EFI/debian/shimx64.efi
```

2. Vérifier la présence de GRUB signé :

```bash
ls -l /boot/efi/EFI/debian/grubx64.efi
```

3. Vérifier que GRUB utilise shim :

```bash
grep shim /boot/grub/grub.cfg
```

## 7. Contrôle des clés MOK

1. S’assurer qu’aucune clé non approuvée n’est importée :

```bash
mokutil --list-enrolled
```

2. Supprimer toute clé MOK non attendue :

```bash
sudo mokutil --delete <fingerprint>
```

# Commentaires

Cette étape concerne seulement les machine physiques. Etant sur des VMs, nous ne l'appliquerons pas ici.