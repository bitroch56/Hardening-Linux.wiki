# Restreindre les accès au dossier /boot

Indice: R29
Niveau de durcissement: Élevé
Person: Rémi Orhon

# Description

Lorsque c’est possible, il est recommandé de ne pas monter automatiquement la partition /boot.

Dans tous les cas, l’accès au dossier /boot doit être uniquement autorisé pour l’utilisateur root.

# Pris sur le wiki ENSIBS
Sauvegarde :
Avant toute modification, assurez-vous de créer une sauvegarde complète du système ou au moins des configurations critiques pour pouvoir restaurer en cas de problème.

Édition du Fichier /etc/fstab :
Ouvrez le fichier /etc/fstab, qui contient les informations de montage des partitions. Trouvez la ligne correspondante à la partition /boot et ajoutez l'option "noauto" pour éviter le montage automatique.

## Éditez le fichier /etc/fstab
sudo nano /etc/fstab

Modifiez la ligne :

/dev/sdXY  /boot  ext4  defaults  0 2

En :

/dev/sdXY  /boot  ext4  defaults,noauto  0 2

Mise à Jour du Système de Démarrage :
Assurez-vous que les outils de gestion du noyau et du chargeur de démarrage sont compatibles avec la modification. Cela peut nécessiter l'installation de versions spécifiques ou la configuration des scripts de mise à jour.

Restreindre les Accès au Dossier /boot :
Définissez les autorisations appropriées pour le dossier /boot afin que seul l'utilisateur root puisse y accéder.

## Réglez les autorisations pour /boot
sudo chown root:root /boot
sudo chmod 700 /boot

Configuration de dpkg :
Configurez dpkg pour effectuer des actions spécifiques avant ou après l'installation de paquets. Vous pouvez utiliser le fichier de configuration /etc/dpkg/dpkg.cfg.d/.

## Créez le fichier de configuration pour dpkg
sudo nano /etc/dpkg/dpkg.cfg.d/01_noauto_boot

## Ajoutez la ligne suivante pour empêcher le montage automatique de /boot
noauto /boot

Vérification :
Redémarrez le système et assurez-vous que la partition /boot n'est pas montée automatiquement. Vérifiez également que seuls l'utilisateur root a accès au dossier /boot.
## Vérifiez les points de montage actuels
df -h

--
* `noauto` : la partition n’est pas montée au démarrage.
* Tu devras monter `/boot` manuellement avant les mises à jour du noyau :

