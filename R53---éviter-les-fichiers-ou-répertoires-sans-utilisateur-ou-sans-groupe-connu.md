# R53 - Éviter les fichiers ou répertoires sans utilisateur ou sans groupe connu

Indice: R53
Niveau de durcissement: Minimal
Person: Matthys Ménez

# Description

Les fichiers ou répertoires sans utilisateur ou groupe identifiable par le système doivent être analysés et éventuellement corrigés afin d’avoir un propriétaire ou un groupe connu du système.

# Mise en place

La commande pour effectuer cette vérification est la suivante : 

```bash
find / -type f \( -nouser -o -nogroup \) -ls 2>/dev/null
```

Nous n’avons, sous Debian 12/13, aucun résultat à cette commande à l’heure du test, donc aucune modification à effectuer.

Sous WSL2, l'environnement Linux est une machine virtuelle (VM) et **`/mnt`** est le point de montage par défaut pour les disques de l'hôte Windows. C'est pour cette raison que des commandes récursives, comme `find` ont tendance à parcourir ce répertoire. J’ai donc décidé de procéder à une requête différente, à savoir :

 

```bash
find /bin /boot /dev /etc /home /init /lib /lost+found /media /opt /proc /root /run /sbin /srv /sys /tmp /usr /var -type f \( -nouser -o -nogroup \) -ls 2>/dev/null
```
