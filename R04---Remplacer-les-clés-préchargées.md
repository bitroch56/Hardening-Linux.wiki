# Remplacer les clés préchargées

Indice: R04
Niveau de durcissement: Élevé
Person: Nath'

# Description

Il est recommandé de remplacer les clés préchargées dans l’UEFI par de nouvelles clés avec lesquelles seront signés : 
- le chargeur de démarrage et le noyau Linux ou
- l’image du noyau Linux au format EFI.

# Mise en place

Voici les étapes défini pour remplacer ses clés : 
`sudo apt install shim-signed sbsigntools mokutil efitools`
1. Générer vos propres clés
- Créer une PK, une KEK et un certificat pour la DB.
```bash
openssl req -new -x509 -newkey rsa:4096 -keyout PK.key -out PK.crt -days 3650 -nodes -subj "/CN=MyPlatformKey/"
openssl req -new -x509 -newkey rsa:4096 -keyout KEK.key -out KEK.crt -days 3650 -nodes -subj "/CN=MyKeyExchangeKey/"
openssl req -new -x509 -newkey rsa:4096 -keyout DB.key -out DB.crt -days 3650 -nodes -subj "/CN=MyDBKey/"
```
- Utiliser un outil comme openssl ou sbsign (Linux) pour générer les certificats et clés.
```bash
sbsign --key DB.key --cert DB.crt --output /boot/efi/EFI/debian/shimx64.efi /boot/efi/EFI/debian/shimx64.efi
sbsign --key DB.key --cert DB.crt --output /boot/vmlinuz-$(uname -r).efi /boot/vmlinuz-$(uname -r)
```

2. Installer les nouvelles clés dans l’UEFI
- Convertir les clés en ESL puis en AUTH
```bash
cert-to-efi-sig-list PK.crt PK.esl
cert-to-efi-sig-list KEK.crt KEK.esl
cert-to-efi-sig-list DB.crt DB.esl

sign-efi-sig-list -k PK.key  -c PK.crt  PK  PK.esl  PK.auth
sign-efi-sig-list -k PK.key  -c PK.crt  KEK KEK.esl KEK.auth
sign-efi-sig-list -k KEK.key -c KEK.crt DB  DB.esl  DB.auth
```
- Entrer dans le BIOS/UEFI et accéder à la section Secure Boot.
- Remplacer les clés PK/KEK/DB existantes par vos clés générées.
- Cette opération peut nécessiter un redémarrage et une validation sécurisée.

3. Signer les images
- Signer le bootloader (ex. grubx64.efi) avec la clé DB.
```bash
sbsign --key DB.key --cert DB.crt --output /boot/efi/EFI/debian/grubx64.efi /usr/lib/grub/x86_64-efi-signed/grubx64.efi
```
- Signer le noyau Linux (ou l’image EFI du noyau) avec la même clé.
````bash
sbsign --key DB.key --cert DB.crt --output /boot/efi/EFI/debian/vmlinuz-$(uname -r).efi /boot/vmlinuz-$(uname -r)
```
- Mettre à jour le GRUB
```bash
sudo update-grub
```
- Vérifier que le système boot correctement après signature.


4. Tester et valider
- Vérifier le secure boot.
```bash
mokutil --sb-state
mokutil --pk
mokutil --kek
mokutil --db
```
- Vérifier les signatures.
```bash
sbverify --list /boot/efi/EFI/debian/grubx64.efi
sbverify --list /boot/efi/EFI/debian/vmlinuz-$(uname -r).efi
```
- Conserver les clés privées dans un emplacement sécurisé (HSM, stockage chiffré).

Étant en environnement virtualisé, cette étape ne nous concerne pas.

# Sources
- Ces commandes ont suivi la [procédure](https://bbs.archlinux.org/viewtopic.php?id=191056) de la communauté Arch Linux.
- La [procédure](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/8/html/managing_monitoring_and_updating_the_kernel/signing-a-kernel-and-modules-for-secure-boot_managing-monitoring-and-updating-the-kernel) de RedHat a également aidé à développer ce point.