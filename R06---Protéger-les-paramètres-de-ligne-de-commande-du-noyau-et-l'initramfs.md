# Objectif

Il est recommandé de protéger les paramètres de ligne de commande du noyau Linux et l’initramfs pour qu’ils soient vérifiés lors du démarrage sécurisé UEFI.

# Classification

Indice : R06
Niveau de durcissement : Élevé
Principe : Noyau

# Sources

* _Recommandations de configuration d'un système GNU/Linux_, ANSSI, rubrique _5.2 Configuration dynamique_, [https://www.ssi.gouv.fr/reco-securite-systeme-linux](https://www.ssi.gouv.fr/reco-securite-systeme-linux)
* [https://www.kernel.org/doc/html/latest/admin-guide/kernel-parameters.html](https://www.kernel.org/doc/html/latest/admin-guide/kernel-parameters.html)
* [https://man7.org/linux/man-pages/man8/sysctl.8.html](https://man7.org/linux/man-pages/man8/sysctl.8.html)

# Procédure

1. Installer les outils nécessaires
sudo apt update
sudo apt install systemd-ukify sbsigntool shim-signed


Vérifier que le noyau et l’initramfs existent :

ls /boot/vmlinuz-* /boot/initrd.img-*

2. Définir les paramètres de ligne de commande du noyau

Créer le fichier /etc/kernel/cmdline :

sudo tee /etc/kernel/cmdline >/dev/null <<EOF
quiet splash apparmor=1 security=apparmor lsm=lockdown,yama,apparmor,bpf
EOF


Ce fichier sera embarqué dans la UKI et authentifié.

3. Générer la Unified Kernel Image (UKI)
sudo ukify \
  --kernel /boot/vmlinuz-$(uname -r) \
  --initrd /boot/initrd.img-$(uname -r) \
  --cmdline /etc/kernel/cmdline \
  --output /boot/efi/EFI/debian/uki-$(uname -r).efi

4. Signer la UKI

Utiliser la clé Debian fournie par shim-signed :

sudo sbsign \
  --key /usr/share/shim-signed/mok/MOK.priv \
  --cert /usr/share/shim-signed/mok/MOK.der \
  --output /boot/efi/EFI/debian/uki-$(uname -r)-signed.efi \
  /boot/efi/EFI/debian/uki-$(uname -r).efi

5. Ajouter l’entrée dans GRUB

Créer /etc/grub.d/06_uki :

sudo tee /etc/grub.d/06_uki >/dev/null <<'EOF'
#!/bin/sh
exec tail -n +3 $0

menuentry "Debian (UKI signed)" {
    insmod part_gpt
    insmod fat
    search --file --no-floppy --set=root /EFI/debian/uki-*-signed.efi
    chainloader /EFI/debian/uki-*-signed.efi
}
EOF


Rendre exécutable et mettre à jour GRUB :

sudo chmod +x /etc/grub.d/06_uki
sudo update-grub

6. Vérifications
6.1. Vérifier Secure Boot
mokutil --sb-state

6.2. Vérifier la signature EFI
sbverify --list /boot/efi/EFI/debian/uki-$(uname -r)-signed.efi

6.3. Vérifier qu’on boote bien via la UKI
cat /proc/cmdline


Les paramètres doivent correspondre au contenu de /etc/kernel/cmdline.

7. Durcissement dynamique sysctl

Créer un fichier /etc/sysctl.d/99-hardening.conf :

fs.suid_dumpable = 0
kernel.kptr_restrict = 2
kernel.dmesg_restrict = 1
kernel.yama.ptrace_scope = 2
net.ipv4.conf.all.rp_filter = 1


Appliquer :

sudo sysctl --system


# Commentaires

Cette recommandation n'est pas appliquée dans notre cas (VM), car seules les machines physiques sont concernées par les configurations de l'UEFI.