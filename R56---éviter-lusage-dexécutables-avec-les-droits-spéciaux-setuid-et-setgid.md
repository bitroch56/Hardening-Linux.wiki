# R56 - Éviter l'usage d'exécutables avec les droits spéciaux setuid et setgid

Indice: R56
Niveau de durcissement: Minimal
Person: Rémi Orhon

# Description

Seuls les logiciels de confiance issus, par exemple, de la distribution ou de dépôts officiels de paquets et spécifiquement conçus pour être utilisés avec les droits spéciaux setuid ou setgid peuvent avoir ces droits positionnés.

# Mise en place

```bash
find / -type f -perm /6000 -ls 2>/dev/null
```

Ou

```bash
find /bin /boot /dev /etc /home /init /lib /lost+found /media /opt /proc /root /run /sbin /srv /sys /tmp /usr /var -type f -perm /6000 -ls 2>/dev/null
```

![image.png](image%2013.png)

Pour retirer les droits spéciaux : 

```bash
chmod u-s <fichier > # Retire le droit spécial setuid
```

```bash
chmod g-s <fichier > # Retire le droit spécial setgid
```

- **À conserver absolument** (fonctionnalités de base) :
    - `/usr/bin/passwd` (changer un mot de passe)
    - `/usr/bin/su` (changement utilisateur root ou autre)
    - `/usr/bin/mount`, `/usr/bin/umount` (si tu veux permettre le montage manuel)
    - `/usr/bin/chfn`, `/usr/bin/chsh`, `/usr/bin/newgrp`, `/usr/bin/gpasswd` (gestion des comptes/groupes)
- **Optionnels selon l’usage** :
    - `/usr/bin/crontab` → si tu n’utilises pas de cron jobs en tant qu’utilisateur, tu peux désactiver.
    - `/usr/bin/dotlockfile` → utilisé par certains agents mail, sinon inutile.
    - `/usr/bin/ssh-agent` et `/usr/lib/openssh/ssh-keysign` → nécessaires si tu utilises des clés SSH avec forwarding ou host-based authentication. Sinon tu peux les désactiver.
    - `/usr/lib/dbus-1.0/dbus-daemon-launch-helper` → utilisé par `dbus`, souvent requis pour desktop environments. Si ta VM est **sans interface graphique**, tu peux envisager de désactiver.
- **Très sensibles mais nécessaires au système** :
    - `/usr/sbin/unix_chkpwd` (utilisé par PAM pour vérifier les mots de passe).

Plutôt que de retirer les droits, le seul éléments problématique que j’ai trouvé pour l’instant étant Exim4, j’ai donc décidé de le retirer entièrement avec ces commandes :

```bash
sudo apt-get remove exim4 exim4-base exim4-config exim4-daemon-light
sudo rm -r /var/log/exim4/
```

[https://www.notion.so](https://www.notion.so)
