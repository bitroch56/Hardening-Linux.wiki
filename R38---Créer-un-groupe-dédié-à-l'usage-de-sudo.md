# Créer un groupe dédié à l'usage de sudo

Indice: R38
Niveau de durcissement: Renforcé
Person: Hugo CHAV

# Description

L’utilisation de sudo doit être réservée à un groupe dédié, distinct des groupes standards de la distribution.
Cela permet :

* d’éviter l’ajout accidentel d’utilisateurs dans un groupe disposant de privilèges trop larges ;

* de maîtriser précisément qui possède la capacité d’élever ses privilèges ;

* de réduire la surface d’attaque en cas de compromission d’un compte standard.

Seuls les membres de ce groupe doivent être autorisés à exécuter des commandes via sudo.

# Mise en place
## Pris sur le wiki ENSIBS

Suivez ces étapes pour mettre en œuvre cette règle :
Création du Groupe dédié à sudo :
Utilisez la commande addgroup pour créer un groupe dédié, par exemple sudogrp.

```bash
sudo addgroup sudogrp
```
Note : Penser à installer sudo s'il n'est pas installé.

```bash
apt-get install sudo
```
Attribution des Droits à sudo pour le Groupe :

Utilisez la commande visudo pour éditer le fichier /etc/sudoers de manière sécurisée.
```bash
sudo visudo
```
Ajoutez la ligne suivante pour attribuer les droits de sudo au groupe sudogrp.
```bash
%sudogrp ALL=(ALL:ALL) ALL
```
Note : Il est important d'utiliser visudo pour éditer le fichier sudoers afin d'éviter des erreurs de syntaxe qui pourraient verrouiller l'accès à sudo.

Vérification des Droits sur sudo :

Vérifiez les droits sur l'exécutable sudo pour vous assurer qu'ils sont corrects.
```bash
ls -al /usr/bin/sudo

-rwsr-xr-x 1 root root 281624 27 juin 13:45 /usr/bin/sudo
```
Assurez-vous que les droits incluent le groupe sudogrp.

Ajouter un utilisateur dans le groupe sudogrp : usermod --append -G sudogrp debian
Tester les accès sudo.

Vérification et Mise à Jour après une Mise à Jour de sudo :
Il est recommandé de vérifier les droits sur l'exécutable sudo après chaque mise à jour du paquet.
Les droits peuvent être mis à jour automatiquement sur la plupart des gestionnaires de paquets.

Cette approche garantit que seuls les membres du groupe sudogrp auront le droit d'utiliser sudo. Il est essentiel de régulièrement vérifier et mettre à jour ces configurations, en particulier après des mises à jour du système ou du paquet sudo, pour maintenir un environnement sécurisé. La prudence lors de la modification du fichier sudoers est également soulignée, et la lecture de la documentation associée est fortement recommandée.

## Source
https://docs.redhat.com/fr/documentation/red_hat_enterprise_linux/9/html/configuring_basic_system_settings/granting-sudo-access-to-a-user_managing-sudo-access