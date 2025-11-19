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
```
openssl req -new -x509 -newkey rsa:4096 -keyout PK.key -out PK.crt -days 3650 -nodes -subj "/CN=MyPlatformKey/"
openssl req -new -x509 -newkey rsa:4096 -keyout KEK.key -out KEK.crt -days 3650 -nodes -subj "/CN=MyKeyExchangeKey/"
openssl req -new -x509 -newkey rsa:4096 -keyout DB.key -out DB.crt -days 3650 -nodes -subj "/CN=MyDBKey/"
```
- Utiliser un outil comme openssl ou sbsign (Linux) pour générer les certificats et clés.
```
sbsign --key DB.key --cert DB.crt --output /boot/efi/EFI/debian/shimx64.efi /boot/efi/EFI/debian/shimx64.efi
sbsign --key DB.key --cert DB.crt --output /boot/vmlinuz-$(uname -r).efi /boot/vmlinuz-$(uname -r)
```

2. Installer les nouvelles clés dans l’UEFI
- Entrer dans le BIOS/UEFI et accéder à la section Secure Boot.
- Remplacer les clés PK/KEK/DB existantes par vos clés générées.
- Cette opération peut nécessiter un redémarrage et validation sécurisée.

3. Signer vos images
- Signer le bootloader (ex. grubx64.efi) avec la clé DB.
- Signer le noyau Linux (ou l’image EFI du noyau) avec la même clé.
- Vérifier que le système boot correctement après signature.

4. Tester et valider
- Tester le démarrage sur plusieurs machines si nécessaire.
- Conserver les clés privées dans un emplacement sécurisé (HSM, stockage chiffré).

Étant en environnement virtualisé, cette étape ne nous concerne pas.