# R43 - Préciser les arguments dans les spécifications sudo

Indice: R43
Niveau de durcissement: Intermédiaire
Person: Hugo CHAV

Toutes les commandes du fichier de configuration sudoers doivent préciser strictement
les arguments autorisés à être utilisés pour un utilisateur donné.
L’usage de * (wildcard) dans les règles doit être autant que possible évité. L’absence
d’arguments auprès d’une commande doit être spécifiée par la présence d’une chaîne
vide ("").

# Exemple
Sur certains systèmes, les évènements noyau ne sont accessibles que par root. Si un
utilisateur doit néanmoins posséder les privilèges lui permettant de les afficher, il
faut restreindre ses arguments afin d’éviter qu’il puisse lire des fichiers arbitraires au
travers de l’option --file :
```bash
user ALL = dmesg ""
```