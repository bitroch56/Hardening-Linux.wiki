# Paramétrer les options de configuration des systèmes de fichiers

Indice: R14  
Niveau de durcissement: Intermédiaire  
Person: Rémi Orhon  
Points Lynis: 1

# Description

Le système de fichiers doit être sécurisé pour empêcher certaines attaques permettant d'accèder aux ressources sensibles.
Le tableau ci-dessous présente les options de configuration des systèmes de fichiers recommandées, ainsi que leur explication : 

Paramètre | Justification
-- | --
`fs.suid_dumpable=0` | Empêche la génération de core dumps pour les exécutables setuid, afin d’éviter la fuite de données sensibles (mots de passe, clés, etc.) provenant de programmes exécutés avec des privilèges élevés.
`fs.protected_fifos=2` | Interdit l’ouverture de fichiers FIFO dans les répertoires sticky (ex. /tmp) lorsqu’ils ne sont pas la propriété de l’utilisateur, empêchant les attaques d’interception de flux ou d’injection de données via des canaux nommés.
`fs.protected_regular=2` | Bloque l’accès à des fichiers réguliers non détenus par l’utilisateur dans les répertoires sticky, pour éviter la lecture ou l’écriture non autorisée dans des fichiers partagés.
`fs.protected_symlinks=1` | Empêche la création ou l’utilisation de liens symboliques pointant vers des fichiers appartenant à d’autres utilisateurs, limitant les attaques de type TOCTOU (Time Of Check – Time Of Use) et les escalades de privilèges via /tmp.
`fs.protected_hardlinks=1` | Interdit la création de liens durs vers des fichiers appartenant à d’autres utilisateurs, réduisant les risques de réutilisation de fichiers supprimés ou d’accès non autorisé après changement de permissions.

# Contrôle Lynis associé

Le contrôle Lynis associé fait partie de la catégorie "Kernel" : [KRNL-6000 - Kernel sysctl values](https://cisofy.com/lynis/controls/KRNL-6000/)

# Mise en place

1. Ecrire la configuration recommandée dans un fichier de configuration dédié : 

```bash
nano /etc/sysctl.d/sysctl-filesystem.conf
```

```
fs.suid_dumpable = 0
fs.protected_fifos=2
fs.protected_regular=2
fs.protected_symlinks=1
fs.protected_hardlinks=1
```

2. Appliquer les changements : 

```bash
sysctl -p /etc/sysctl.d/sysctl-filesystem.conf
```