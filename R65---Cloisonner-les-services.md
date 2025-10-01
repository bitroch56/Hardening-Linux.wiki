# Cloisonner les services

Indice: R65
Niveau de durcissement: Renforcé
Person: Matthys Ménez

# Description

Dans le cadre du principe de minimisation, il est recommandé de cloisonner les services avec les mécanismes de confinement, de filtrage et d’isolation disponibles dans le noyau Linux.

# Mise en place
## systemd
Pour les services système standards, le mécanisme de gestion systemd permet d'appliquer les fonctionnalités d'isolation du noyau (namespaces, cgroups, seccomp, capabilities) de manière simple et puissante directement dans le fichier d'unité (.service). Chaque service doit s'exécuter sous un utilisateur et un groupe dédiés et non privilégiés.

## Directives de sandboxing dans systemd
Modifiez le fichier d'unité du service (ex. : /etc/systemd/system/mon_service.service) dans la section [Service].

## Approche par conteneurs légers (Podman/Docker)
La conteneurisation est une application des techniques de cloisonnement (Linux Namespaces pour l'isolation et cgroups pour la limitation des ressources). Pour le niveau Renforcé, il faut utiliser des options de sécurité explicites.

# Guides utiles à suivre à chaque installation d'un nouveau service : 
[Directives Systemd](https://man7.org/linux/man-pages/man7/systemd.directives.7.html)

Contenairisation : 

[Podman](https://podman.io/docs)

[Docker](https://docs.docker.com/guides/)

