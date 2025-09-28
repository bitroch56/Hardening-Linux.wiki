# R59 - Utiliser des dépôts de paquets de confiance

Indice: R59
Niveau de durcissement: Minimal
Person: Matthys Ménez

# Description

Seuls les dépôts internes à l’organisation ou officiels (de la distribution ou de d’un éditeur) doivent être utilisés.

# Mise en place

Lors de l’installation de Debian, seuls les dépôts officiels Debian sont renseignés via la commande suivante : 

```bash
cat /etc/apt/sources.list
```

Une bonne pratique (qui n’est pas forcément liée aux recommandation de l’ANSSI) est de commenter sa liste de sources, surtout dans un environnement partagé, pour clarifier chaque dépôts ajoutés pour un besoin : 

![image.png](image%2012.png)
