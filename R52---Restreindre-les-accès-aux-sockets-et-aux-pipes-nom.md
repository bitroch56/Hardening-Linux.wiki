# Restreindre les accès aux sockets et aux pipes nommées

Indice: R52
Niveau de durcissement: Intermédiaire
Person: Nath'

# Objectif

Les *sockets* et *pipes* nommées doivent être protégées en accès par un répertoire possédant des droits appropriés. Les droits de la *socket* ou du *pipe* nommé doivent également restreindre les accès.

>Information : Plusieurs commandes permettent d’obtenir des informations sur les sockets en cours
d’utilisation sur le système. Suivant la politique de sécurité appliquée et les modules
chargés, le résultat affiché peut ne pas être exhaustif.
Les commandes suivantes listent l’ensemble des sockets et les informations des processus
associées pour des sockets locales :
```
# sockstat
# ss -xp
```
La commande suivante liste les renseignements sur l’utilisation des ressources IPC :
```
# ipcs
```
La commande suivante liste l’ensemble des mémoires virtuelles partagées par les
processus et leurs droits d’accès associés :
```
# ls /dev/shm
```
La commande suivante permet d’obtenir des informations détaillées sur les I/O et
IPC pour les processus du système :
```
# lsof
```
>Attention: Les sockets locales ne doivent pas être créées à la racine d’un répertoire temporaire accessible en écriture à tous.

# Procédure
Les commandes suivantes listent l’ensemble des sockets et les informations des processus
associées pour des sockets locales :
`# sockstat`
`# ss -xp`

La commande suivante liste les renseignements sur l’utilisation des ressources IPC :
`# ipcs`

La commande suivante liste l’ensemble des mémoires virtuelles partagées par les
processus et leurs droits d’accès associés :
`# ls /dev/shm`

La commande suivante permet d’obtenir des informations détaillées sur les I/O et
IPC pour les processus du système :
`# lsof`

Pour aller plus vite on peut également lister les sockets à risques :
`find /run /var/run -type s -perm /002`


Selon ce que l'on souhaite, il faut ajouter des droits sur le fichier parent des pipes:
```bash
chmod 700 /chemin/vers/repertoire
```

## Sockets par défaut

Pour ne pas casser la configuration, seulement ces sockets sont configurable :
```
chmod 660 /run/dhcpcd/enp0s3-4.unpriv.sock
chmod 660 /run/ssh-unix-local/socket
chmod 660 /run/user/1000/bus
chmod 660 /run/systemd/notify
```

# Sources
- [Permission de fichiers](https://www.debian.org/doc/manuals/debian-reference/ch01.fr.html#thenumericmodefoinchmodbcommands)
- [Recommandations de sécurité relatives à un système GNU/Linux](https://cyber.gouv.fr/publications/recommandations-de-securite-relatives-un-systeme-gnulinux)