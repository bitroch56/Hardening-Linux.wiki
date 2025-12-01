# Partitionnement type

Indice: R28

Niveau de durcissement: Intermédiaire

Personne: Hugo CHAV

# Description

Le partitionnement type recommandé est le suivant :

| **Point de montage** | **Options** | **Description** |
| --- | --- | --- |
| / | *(sans option)* | Partition racine, contient le reste de l’arborescence |
| /boot | nosuid,nodev,noexec (noauto opt) | Contient le noyau et le chargeur de démarrage. Pas d’accès nécessaire une fois le boot terminé (sauf mise à jour) |
| /opt | nosuid,nodev (ro opt) | Packages additionnels au système. Montage en lecture seule si non utilisé |
| /tmp | nosuid,nodev,noexec | Fichiers temporaires. Ne doit contenir que des éléments non exécutables. Nettoyé après redémarrage ou préférablement de type tmpfs |
| /srv | nosuid,nodev (noexec,ro opt) | Contient des fichiers servis par un service type Web, FTP… |
| /home | nosuid,nodev,noexec | Contient les répertoires HOME des utilisateurs |
| /proc | hidepid=2 | Contient des informations sur les processus et le système |
| /usr | nodev | Contient la majorité des utilitaires et fichiers système |
| /var | nosuid,nodev,noexec | Partition contenant des fichiers variables (mails, PID, bases de données…) |
| /var/log | nosuid,nodev,noexec | Contient les logs du système |
| /var/tmp | nosuid,nodev,noexec | Fichiers temporaires conservés après extinction |

# Mise en place
```bash
sudo cp /etc/fstab /etc/fstab.backup.$(date +%F)
```

```bash
# /etc/fstab - Configuration durcie

# === Partitions physiques ===
UUID=<UUID_racine> /     ext4 defaults,errors=remount-ro,relatime 0 1
UUID=<UUID_boot> /boot ext4 defaults,nosuid,nodev,noexec,relatime 0 2
/dev/mapper/debian--vg-swap_1 none swap sw 0 0

# === Systèmes de fichiers virtuels ===
proc  /proc proc defaults,hidepid=2 0 0
tmpfs /tmp  tmpfs defaults,nosuid,nodev,noexec,mode=1777 0 0

# === Sécurisation optionnelle (montages logiques) ===
/var/tmp /var/tmp none bind,nosuid,nodev,noexec 0 0
/home     /home     none bind,nosuid,nodev,noexec 0 0
/srv      /srv      none bind,nosuid,nodev,noexec 0 0
/opt      /opt      none bind,nosuid,nodev,noexec 0 0
```

Il faut ensuite redémarrer la machine : 
```bash
sudo reboot
```

# Source 

Guide de l'anssi (version 2) : [fr_np_linux_configuration-v2.0.pdf](https://github.com/user-attachments/files/23850067/fr_np_linux_configuration-v2.0.pdf)

