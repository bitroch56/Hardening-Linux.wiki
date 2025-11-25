# Désactiver les comptes de service

Indice: R34
Niveau de durcissement: Intermédiaire
Person: Rémi Orhon

# Description

Les comptes de service doivent être désactivés.

# Mise en place
Lister les comptes de service : `awk -F: '($3 < 1000) {print $1}' /etc/passwd`
Désactiver le login possible sur ces comptes:
```
usermod -s /usr/sbin/nologin games
usermod -s /usr/sbin/nologin news
usermod -s /usr/sbin/nologin uucp
usermod -s /usr/sbin/nologin www-data
usermod -s /usr/sbin/nologin list
usermod -s /usr/sbin/nologin irc
usermod -s /usr/sbin/nologin nobody
usermod -s /usr/sbin/nologin Debian-exim
```

Désactiver un compte : `sudo passwd -l nom_utilisateur`