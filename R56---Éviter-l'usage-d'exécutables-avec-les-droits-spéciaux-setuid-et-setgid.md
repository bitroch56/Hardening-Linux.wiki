# Éviter l'usage d'exécutables avec les droits spéciaux setuid et setgid

Indice: R56  
Niveau de durcissement: Minimal

# Description

Seuls les logiciels de confiance issus, par exemple, de la distribution ou de dépôts officiels de paquets et spécifiquement conçus pour être utilisés avec les droits spéciaux setuid ou setgid peuvent avoir ces droits positionnés.

# Mise en place

Pour afficher toutes les permisssions, utilisez cette commande :
```bash
find / -type f -perm /6000 -ls 2>/dev/null
```
Ou

```bash
find /bin /boot /dev /etc /home /init /lib /lost+found /media /opt /proc /root /run /sbin /srv /sys /tmp /usr /var -type f -perm /6000 -ls 2>/dev/null
```

Voici la sortie attendue :
![image.png](image%2013.png)

Pour chaque ligne de permission affichée, il faut ensuite retirer les droits spéciaux considérés comme inutiles : 

1. Retirer le droit spécial `setuid` :
```bash
chmod u-s <chemin-fichier>
```

2. Retirer le droit spécial `setgid` :
```bash
chmod g-s <chemin-fichier>
```

- **À conserver absolument** :
    - `/usr/bin/passwd` : changement d'un mot de passe
    - `/usr/bin/su` : changement utilisateur root ou autre
    - `/usr/bin/mount` et `/usr/bin/umount` : si besoin de permettre le montage manuel
    - `/usr/bin/chfn`, `/usr/bin/chsh`, `/usr/bin/newgrp` et `/usr/bin/gpasswd` : gestion des comptes/groupes
- **Optionnels selon l’usage** :
    - `/usr/bin/crontab` : si auncun cron job n'est utilisé en tant qu’utilisateur, vous pouvez désactiver
    - `/usr/bin/dotlockfile` : utilisé par certains agents mail, sinon inutile
    - `/usr/bin/ssh-agent` et `/usr/lib/openssh/ssh-keysign` : nécessaires si vous utilisez des clés SSH avec forwarding ou host-based authentication. Sinon vous pouvez les désactiver.
    - `/usr/lib/dbus-1.0/dbus-daemon-launch-helper` : utilisé par `dbus`, souvent requis pour desktop environments. Si votre VM est **sans interface graphique**, vous pouvez envisager de désactiver.
- **Très sensibles mais nécessaires au système** :
    - `/usr/sbin/unix_chkpwd` : utilisé par PAM pour vérifier les mots de passe

Plutôt que de retirer les droits, le seul éléments problématique que nous avons trouvé pour l’instant étant Exim4, nous avons donc décidé de le retirer entièrement avec ces commandes :

```bash
sudo apt-get remove exim4 exim4-base exim4-config exim4-daemon-light
sudo rm -r /var/log/exim4/
```