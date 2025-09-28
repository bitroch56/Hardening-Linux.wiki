# R62 - Désactiver les services non nécessaires

Indice: R62
Niveau de durcissement: Minimal
Person: Matthys Ménez

# Description

Seuls les composants strictement nécessaires au service rendu par le système doivent être installés.
Tout service, et particulièrement ceux en écoute active sur le réseau, est un élément sensible. Seuls ceux connus et requis pour le fonctionnement et la maintenance doivent être installés. Il est recommandé de désinstaller les services dont la présence ne peut être justifiée ou de les désactiver si leur désinstallation n’est pas possible.

# Mise en place

Lancer la commande suivante pour lister les services installés sur la machine :

```bash
systemctl list-unit-files --type=service
```

Dans notre cas, nous identifions le service `exim4` comme inutile. Voici la commande pour le supprimer :

```bash
apt remove --purge exim4*
```

Il est aussi possible de supprimer les paquets non-utilisés (par exemple, reliquats d’un service déjà supprimé)

```bash
apt autoremove
```
