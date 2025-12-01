# Désactiver les comptes utilisateur inutilisés

Indice: R30
Niveau de durcissement: Minimal
Person: Hugo CHAV

| N° recommendations | 30 |
| --- | --- |
| Niveau MIRE | M |
| Principe de sécurité | Moindre privilèges |
| Contrôle Lynis associé | Aucun |

# Description

La recommandation R30 vise à réduire la surface d’attaque du système en désactivant tous les comptes utilisateurs qui ne sont pas nécessaires au fonctionnement opérationnel de la machine.
Les comptes inutilisés représentent un risque important car :

- ils peuvent servir de point d’entrée à un attaquant,

- ils disposent parfois de mots de passe par défaut ou faibles,

- ils permettent des attaques par force brute ou des élévations de privilèges,

- ils peuvent être oubliés et ne pas être surveillés.

L’objectif est donc de limiter strictement les comptes actifs à ceux indispensables.

# Mise en place

Pour vérifier cela, il faut effectuer la commande suivante, listant les différents comptes de la VM : 

```bash
cat /etc/passwd
```

Voici le résultat sur la VM d'Hugo :

```
root:x:0:0:root:/root:/bin/bash
daemon:x:1:1:daemon:/usr/sbin:/usr/sbin/nologin
bin:x:2:2:bin:/bin:/usr/sbin/nologin
sys:x:3:3:sys:/dev:/usr/sbin/nologin
sync:x:4:65534:sync:/bin:/bin/sync
games:x:5:60:games:/usr/games:/usr/sbin/nologin
man:x:6:12:man:/var/cache/man:/usr/sbin/nologin
lp:x:7:7:lp:/var/spool/lpd:/usr/sbin/nologin
mail:x:8:8:mail:/var/mail:/usr/sbin/nologin
news:x:9:9:news:/var/spool/news:/usr/sbin/nologin
uucp:x:10:10:uucp:/var/spool/uucp:/usr/sbin/nologin
proxy:x:13:13:proxy:/bin:/usr/sbin/nologin
www-data:x:33:33:www-data:/var/www:/usr/sbin/nologin
backup:x:34:34:backup:/var/backups:/usr/sbin/nologin
list:x:38:38:Mailing List Manager:/var/list:/usr/sbin/nologin
irc:x:39:39:ircd:/run/ircd:/usr/sbin/nologin
_apt:x:42:65534::/nonexistent:/usr/sbin/nologin
nobody:x:65534:65534:nobody:/nonexistent:/usr/sbin/nologin
systemd-network:x:998:998:systemd Network Management:/:/usr/sbin/nologin
dhcpcd:x:100:65534:DHCP Client Daemon:/usr/lib/dhcpcd:/bin/false
systemd-timesync:x:991:991:systemd Time Synchronization:/:/usr/sbin/nologin
messagebus:x:990:990:System Message Bus:/nonexistent:/usr/sbin/nologin
sshd:x:989:65534:sshd user:/run/sshd:/usr/sbin/nologin
test:x:1000:1000:test,,,:/home/test:/bin/bash
Debian-exim:x:101:104::/var/spool/exim4:/usr/sbin/nologin
```

A part pour le compte “test” (qui est le compte utilisateur principal de la VM), les différents comptes listés sont des comptes de “services”. Voici le détail de chacun de ces comptes et le verdict quand à leur conservation ou non :

| **Compte** | **Rôle** | **A conserver** |
| --- | --- | --- |
| root | Superutilisateur | Oui |
| daemon | Tâches de fond système | Oui |
| bin | Propriétaire de binaires système | Oui |
| sys | Processus système | Oui |
| sync | Commande `sync` | Oui |
| games | Jeux installés | Non |
| man | Documentation (`man`) | Oui |
| lp | Impression | Oui |
| mail | Système de mail | Oui |
| news | Système de news (obsolète) | Non |
| uucp | Transfert UNIX obsolète | Non |
| proxy | Proxy local | Oui |
| www-data | Serveur web (Apache, Nginx…) | Non |
| backup | Sauvegardes | Oui |
| list | Mailing lists | Non |
| irc | Serveur IRC | Non |
| _apt | Utilisé par apt/dpkg | Oui |
| nobody | Utilisateur générique sans privilège | Non |
| systemd-network | Réseau systemd | Oui |
| dhcpcd | Client DHCP | Oui |
| messagebus | D-Bus | Oui |
| Debian-exim | Serveur mail (Exim) | Non (Exim est un outil de mail, non utilisé) |

Cette liste est à faire évoluer en fonction de l’ajout de compte et de services (pour le moment, www-data n’est pas nécessaire, mais pourra l’être plus tard).

Voici les commandes effectuées pour désactiver les comptes

```bash
sudo usermod -L news
sudo usermod -L uucp
sudo usermod -L games
sudo usermod -L irc
sudo usermod -L nobody
sudo usermod -L list
sudo usermod -L www-data
sudo usermod -L Debian-exim
```

On peut vérifier les comptes verrouillés avec la commande suivante (! signifiant “Compte verrouillé”) : 

```bash
sudo grep '!' /etc/shadow
```

<img width="487" height="270" alt="image" src="https://github.com/user-attachments/assets/4b7169ad-60de-4b7e-8dba-2c2e09bd3fc1" />
