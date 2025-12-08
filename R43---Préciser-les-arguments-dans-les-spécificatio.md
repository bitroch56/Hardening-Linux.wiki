# R43 - Préciser les arguments dans les spécifications sudo

Indice: R43
Niveau de durcissement: Intermédiaire
Person: Hugo CHAV

# Description
La recommandation R43 impose que toutes les commandes définies dans le fichier sudoers soient associées à une liste d’arguments explicite et strictement contrôlée. Cela permet aux utilisateurs ayant les droits sudo d’exécuter une commande en tant que root. Si une règle sudo autorise un utilisateur à lancer une commande sans restriction d’arguments, il pourrait détourner cette commande pour obtenir un shell root, modifier des fichiers sensibles ou réaliser une élévation de privilèges.

# Mise en place
Sur certains systèmes, les évènements noyau ne sont accessibles que par root. Si un
utilisateur doit néanmoins posséder les privilèges lui permettant de les afficher, il
faut restreindre ses arguments afin d’éviter qu’il puisse lire des fichiers arbitraires au
travers de l’option --file :
```bash
visudo

user ALL=(root) /usr/bin/dmesg ""
```

# Source
[fr_np_linux_configuration-v2.0.pdf](https://github.com/user-attachments/files/24039870/fr_np_linux_configuration-v2.0.pdf)
