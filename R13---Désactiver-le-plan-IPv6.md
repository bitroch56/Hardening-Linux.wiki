# Désactiver le plan IPv6

Indice: R13
Niveau de durcissement: Intermédiaire
Person: Nath'

# Description
Quand IPv6 n’est pas utilisé, il est recommandé de désactiver la pile IPv6 en :
- ajoutant la directive ipv6.disable=1 à la liste des paramètres du noyau choisi lors
du démarrage en plus de celles déjà présentes dans les fichiers de configuration
du chargeur de démarrage,
- activant les options de configuration du réseau présentées dans la liste ci-dessous.

# Mise en place
1. Modifier le fichier GRUB
Cette méthode empêche IPv6 d’être chargé au démarrage.

Modifier le fichier `/etc/default/grub` :
```
GRUB_CMDLINE_LINUX_DEFAULT="quiet ipv6.disable=1"
```

Puis on update le grub : `sudo update-grub`
2. Désactivation via sysctl
Même si la désactivation via GRUB est suffisante, on ajoute ces paramètres pour forcer la désactivation au niveau réseau, même si le module IPv6 est chargé dynamiquement (cas rare).

On créer le fichier `/etc/sysctl.d/99-disable-ipv6.conf`: 
```
net.ipv6.conf.all.disable_ipv6 = 1
net.ipv6.conf.default.disable_ipv6 = 1
net.ipv6.conf.lo.disable_ipv6 = 1
```

Puis on recharge la configuration : `sudo sysctl --system`

# Source : 
- https://www.numetopia.fr/comment-desactiver-ipv6-sur-ubuntu-ou-linux-mint/
