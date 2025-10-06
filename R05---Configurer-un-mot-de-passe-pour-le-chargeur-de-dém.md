# Configurer un mot de passe pour le chargeur de démarrage

Indice: R05
Niveau de durcissement: Intermédiaire
Person: Hugo CHAV

# Description

Un chargeur de démarrage permettant de protéger son démarrage par mot de passe est à privilégier. Ce mot de passe doit empêcher un utilisateur quelconque de modifier ses options de configuration.
Quand le chargeur de démarrage n’offre pas la possibilité de lui adjoindre un mot de passe, une autre mesure technique ou organisationnelle doit être mise en place afin de bloquer toutes tentatives de modification des options de configuration par un utilisateur non-autorisé.

# Mise en place

Sur nos VMs, nous avons la possibilité d’ajouter un mot de passe au GRUB.

```bash
sudo apt install grub-common
sudo grub-mkpasswd-pbkdf2 # générer mot de passe chiffré
nano /etc/grub.d/40_custom # éditer /etc/grub.d/40_custom
	set superusers="admin" # liste des users autorisés à accéder au GRUB
	password_pbkdf2 admin <HASH> # hash du mdp généré juste avant
sudo update-grub
```

```bash
grub-mkpasswd-pbkdf2
...
Entrez le mot de passe : 
Entrez de nouveau le mot de passe : 
Le hachage PBKDF2 du mot de passe est grub.pbkdf2.sha512.10000.<hex>.<hex>
...
```

OU

```bash
nano /etc/grub.d/01_users
...
#!/bin/bash

set superusers="grub-admin"
password grub-admin grub.pbkdf2.sha512.10000.<hex>.<hex>
...
```

```bash
chmod a+x /etc/grub.d/01_users
```